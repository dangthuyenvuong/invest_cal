// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FeatureSettingImpl _$$FeatureSettingImplFromJson(Map json) =>
    $checkedCreate(r'_$FeatureSettingImpl', json, ($checkedConvert) {
      final val = _$FeatureSettingImpl(
        featureType: $checkedConvert(
          'featureType',
          (v) => $enumDecode(_$FeatureTypeEnumMap, v),
        ),
        leverage: $checkedConvert('leverage', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$$FeatureSettingImplToJson(
  _$FeatureSettingImpl instance,
) => <String, dynamic>{
  'featureType': _$FeatureTypeEnumMap[instance.featureType]!,
  'leverage': instance.leverage,
};

const _$FeatureTypeEnumMap = {
  FeatureType.cross: 'cross',
  FeatureType.isolated: 'isolated',
};

_$FeatureInputImpl _$$FeatureInputImplFromJson(
  Map json,
) => $checkedCreate(r'_$FeatureInputImpl', json, ($checkedConvert) {
  final val = _$FeatureInputImpl(
    size: $checkedConvert('size', (v) => (v as num?)?.toDouble() ?? 0),
    margin: $checkedConvert('margin', (v) => (v as num?)?.toDouble() ?? 0),
    volume: $checkedConvert('volume', (v) => (v as num?)?.toDouble() ?? 0),
    percent: $checkedConvert('percent', (v) => (v as num?)?.toInt() ?? 0),
    takeProfit: $checkedConvert(
      'takeProfit',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    stopLoss: $checkedConvert('stopLoss', (v) => (v as num?)?.toDouble() ?? 0),
    balance: $checkedConvert('balance', (v) => (v as num?)?.toDouble() ?? 0),
  );
  return val;
});

Map<String, dynamic> _$$FeatureInputImplToJson(_$FeatureInputImpl instance) =>
    <String, dynamic>{
      'size': instance.size,
      'margin': instance.margin,
      'volume': instance.volume,
      'percent': instance.percent,
      'takeProfit': instance.takeProfit,
      'stopLoss': instance.stopLoss,
      'balance': instance.balance,
    };
