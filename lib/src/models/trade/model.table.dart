// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// Generator: TableSchemaBuilder
// **************************************************************************

final TradeCommandTable = SqlTable<TradeCommand>(
  name: 'trade_command',
  fields: [
    Field(name: 'id', type: 'TEXT', isPrimaryKey: true, isNotNull: true),
    Field(name: 'symbol', type: 'TEXT', isNotNull: true),
    Field(name: 'type', type: 'TEXT', isNotNull: true),
    Field(name: 'commands', type: 'JSON', isNotNull: true),
    Field(name: 'isClosed', type: 'BOOLEAN', isNotNull: true),
    Field(name: 'closingDate', type: 'TEXT'),
    Field(name: 'roi', type: 'REAL', isNotNull: true),
    Field(name: 'pnl', type: 'REAL', isNotNull: true),
    Field(name: 'marginRatio', type: 'REAL', isNotNull: true),
    Field(name: 'note', type: 'TEXT', isNotNull: true),
    Field(name: 'exitPrice', type: 'REAL', isNotNull: true),
    Field(name: 'isTest', type: 'BOOLEAN', isNotNull: true),
  ],
  toJson: (TradeCommand model) => model.toJson(),
  toModel: TradeCommand.fromJson,
);

extension TradeCommandTableExtension on TradeCommand {
  Future<void> syncToLocal() async {
    TradeCommandTable.updateOrCreate(this);
  }

  Future<void> delete() async {
    TradeCommandTable.deleteById(this.id);
  }
}
