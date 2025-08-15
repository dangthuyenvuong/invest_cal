// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompoundInterestModelImpl _$$CompoundInterestModelImplFromJson(Map json) =>
    $checkedCreate(r'_$CompoundInterestModelImpl', json, ($checkedConvert) {
      final val = _$CompoundInterestModelImpl(
        capital: $checkedConvert('capital', (v) => (v as num).toDouble()),
        interest: $checkedConvert('interest', (v) => (v as num).toDouble()),
        days: $checkedConvert('days', (v) => (v as num).toInt()),
        startDate: $checkedConvert(
          'startDate',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$$CompoundInterestModelImplToJson(
  _$CompoundInterestModelImpl instance,
) => <String, dynamic>{
  'capital': instance.capital,
  'interest': instance.interest,
  'days': instance.days,
  'startDate': instance.startDate.toIso8601String(),
};

_$TradeCommandByDateImpl _$$TradeCommandByDateImplFromJson(Map json) =>
    $checkedCreate(r'_$TradeCommandByDateImpl', json, ($checkedConvert) {
      final val = _$TradeCommandByDateImpl(
        date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
        trades: $checkedConvert(
          'trades',
          (v) => (v as List<dynamic>)
              .map(
                (e) =>
                    TradeCommand.fromJson(Map<String, dynamic>.from(e as Map)),
              )
              .toList(),
        ),
        pnl: $checkedConvert('pnl', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$$TradeCommandByDateImplToJson(
  _$TradeCommandByDateImpl instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'trades': instance.trades.map((e) => e.toJson()).toList(),
  'pnl': instance.pnl,
};
