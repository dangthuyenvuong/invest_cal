// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommandImpl _$$CommandImplFromJson(Map json) =>
    $checkedCreate(r'_$CommandImpl', json, ($checkedConvert) {
      final val = _$CommandImpl(
        id: $checkedConvert('id', (v) => v as String),
        size: $checkedConvert('size', (v) => (v as num).toDouble()),
        margin: $checkedConvert('margin', (v) => (v as num).toDouble()),
        entryPrice: $checkedConvert('entryPrice', (v) => (v as num).toDouble()),
        leverage: $checkedConvert('leverage', (v) => (v as num).toDouble()),
        status: $checkedConvert(
          'status',
          (v) =>
              $enumDecodeNullable(_$CommandStatusEnumMap, v) ??
              CommandStatus.created,
        ),
        isActive: $checkedConvert('isActive', (v) => v as bool? ?? false),
        enabled: $checkedConvert('enabled', (v) => v as bool? ?? true),
        isLocked: $checkedConvert('isLocked', (v) => v as bool? ?? false),
        cryptoAmount: $checkedConvert(
          'cryptoAmount',
          (v) => (v as num?)?.toDouble() ?? 0.0,
        ),
        priceAvg: $checkedConvert(
          'priceAvg',
          (v) => (v as num?)?.toDouble() ?? 0.0,
        ),
        takeProfit: $checkedConvert(
          'takeProfit',
          (v) => (v as num?)?.toDouble() ?? 0.0,
        ),
        pnl: $checkedConvert('pnl', (v) => (v as num?)?.toDouble() ?? 0.0),
        liqPrice: $checkedConvert(
          'liqPrice',
          (v) => (v as num?)?.toDouble() ?? 0.0,
        ),
        isExpanded: $checkedConvert('isExpanded', (v) => v as bool? ?? true),
      );
      return val;
    });

Map<String, dynamic> _$$CommandImplToJson(_$CommandImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'size': instance.size,
      'margin': instance.margin,
      'entryPrice': instance.entryPrice,
      'leverage': instance.leverage,
      'status': _$CommandStatusEnumMap[instance.status]!,
      'isActive': instance.isActive,
      'enabled': instance.enabled,
      'isLocked': instance.isLocked,
      'cryptoAmount': instance.cryptoAmount,
      'priceAvg': instance.priceAvg,
      'takeProfit': instance.takeProfit,
      'pnl': instance.pnl,
      'liqPrice': instance.liqPrice,
      'isExpanded': instance.isExpanded,
    };

const _$CommandStatusEnumMap = {
  CommandStatus.created: 'created',
  CommandStatus.scheduled: 'scheduled',
  CommandStatus.executed: 'executed',
};

_$TradeCommandImpl _$$TradeCommandImplFromJson(Map json) => $checkedCreate(
  r'_$TradeCommandImpl',
  json,
  ($checkedConvert) {
    final val = _$TradeCommandImpl(
      id: $checkedConvert('id', (v) => v as String),
      symbol: $checkedConvert('symbol', (v) => v as String),
      type: $checkedConvert('type', (v) => $enumDecode(_$TradeTypeEnumMap, v)),
      commands: $checkedConvert(
        'commands',
        (v) => (v as List<dynamic>)
            .map((e) => Command.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      isClosed: $checkedConvert(
        'isClosed',
        (v) => v == null ? false : const BooleanConverter().fromJson(v),
      ),
      closingDate: $checkedConvert(
        'closingDate',
        (v) =>
            _$JsonConverterFromJson<String, DateTime>(
              v,
              const DateTimeConverter().fromJson,
            ) ??
            null,
      ),
      roi: $checkedConvert('roi', (v) => (v as num?)?.toDouble() ?? 0),
      pnl: $checkedConvert('pnl', (v) => (v as num?)?.toDouble() ?? 0),
      marginRatio: $checkedConvert(
        'marginRatio',
        (v) => (v as num?)?.toDouble() ?? 0,
      ),
      note: $checkedConvert('note', (v) => v as String? ?? ''),
      exitPrice: $checkedConvert(
        'exitPrice',
        (v) => (v as num?)?.toDouble() ?? 0,
      ),
      isTest: $checkedConvert(
        'isTest',
        (v) => v == null ? false : const BooleanConverter().fromJson(v),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$$TradeCommandImplToJson(_$TradeCommandImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'type': _$TradeTypeEnumMap[instance.type]!,
      'commands': instance.commands.map((e) => e.toJson()).toList(),
      'isClosed': const BooleanConverter().toJson(instance.isClosed),
      'closingDate': _$JsonConverterToJson<String, DateTime>(
        instance.closingDate,
        const DateTimeConverter().toJson,
      ),
      'roi': instance.roi,
      'pnl': instance.pnl,
      'marginRatio': instance.marginRatio,
      'note': instance.note,
      'exitPrice': instance.exitPrice,
      'isTest': const BooleanConverter().toJson(instance.isTest),
    };

const _$TradeTypeEnumMap = {TradeType.buy: 'buy', TradeType.sell: 'sell'};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
