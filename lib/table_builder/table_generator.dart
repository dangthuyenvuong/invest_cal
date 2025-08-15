import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:analyzer/dart/element/type.dart';
import 'table_schema.dart';

class TableSchemaBuilder extends GeneratorForAnnotation<TableSchema> {
  @override
  String generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    if (element is! ClassElement) return '';

    final className = element.displayName;
    final tableName = _toSnakeCase(className); // e.g. Task → task

    final buffer = StringBuffer();
    
    buffer.writeln("final ${className}Table = SqlTable<$className>(");
    buffer.writeln("  name: '$tableName',");
    buffer.writeln("  fields: [");

    final constructor = element.constructors.firstWhere(
      (c) => c.name.isEmpty,
      orElse: () => throw Exception('No unnamed constructor found'),
    );

    // for (final field in element.fields.where((f) => !f.isStatic)) {
    // final fieldName = field.name;
    // final isNotNull = !field.type.nullabilitySuffix.name.contains('question');
    // final type = _mapTypeToSql(field.type);


    final fields = constructor.parameters;
    // fields.add(ParameterElement(
    //   name: 'is_sync',
    //   type: DartType.fromString('bool'),
    //   isRequired: false,
    // ));

    for (final param in fields) {
      final fieldName = param.name;
      final type = _mapTypeToSql(param.type);
      final isNotNull = !param.type.getDisplayString(withNullability: true).endsWith('?');

      final isPrimaryKey = fieldName == 'id' ? 'true' : 'false';
      final isSearch = ['name', 'content'].contains(fieldName)
          ? 'true'
          : 'false';
      final isUnique = fieldName == 'name' ? 'true' : 'false';

      buffer.writeln("    Field(");
      buffer.writeln("      name: '$fieldName',");
      buffer.writeln("      type: '$type',");
      if (isSearch == 'true') buffer.writeln("      isSearch: $isSearch,");
      if (isUnique == 'true') buffer.writeln("      isUnique: $isUnique,");
      if (isPrimaryKey == 'true')
        buffer.writeln("      isPrimaryKey: $isPrimaryKey,");
      if (isNotNull) buffer.writeln("      isNotNull: true,");
      buffer.writeln("    ),");
    }

    buffer.writeln("  ],");
    buffer.writeln("  toJson: ($className model) => model.toJson(),");
    buffer.writeln("  toModel: $className.fromJson,");
    buffer.writeln(");");
    buffer.writeln("");
    buffer.writeln("extension ${className}TableExtension on $className {");
    buffer.writeln("  Future<void> syncToLocal() async {");
    buffer.writeln("    ${className}Table.updateOrCreate(this);");
    buffer.writeln("  }");
    buffer.writeln("  Future<void> delete() async {");
    buffer.writeln("    ${className}Table.deleteById(this.id);");
    buffer.writeln("  }");
    buffer.writeln("}");

    return buffer.toString();
  }

  String _mapTypeToSql(DartType type) {
    final typeStr = type.getDisplayString(withNullability: false);

    if (typeStr.contains('List')) {
      return 'JSON';
    }

    switch (typeStr) {
      case 'int':
        return 'INTEGER';
      case 'String':
        return 'TEXT';
      case 'double':
        return 'REAL';
      case 'bool':
        return 'BOOLEAN';
      default:
        return 'TEXT';
    }
  }

  String _toSnakeCase(String input) {
    final regex = RegExp(r'(?<=[a-z])[A-Z]');
    return input.replaceAllMapped(regex, (m) => '_${m.group(0)}').toLowerCase();
  }
}
