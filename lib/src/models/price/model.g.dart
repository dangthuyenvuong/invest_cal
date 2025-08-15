// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PriceModelImpl _$$PriceModelImplFromJson(Map json) =>
    $checkedCreate(r'_$PriceModelImpl', json, ($checkedConvert) {
      final val = _$PriceModelImpl(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        price: $checkedConvert('price', (v) => v as String),
        qty: $checkedConvert('qty', (v) => v as String),
        quoteQty: $checkedConvert('quoteQty', (v) => v as String),
        isBuyerMaker: $checkedConvert('isBuyerMaker', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$$PriceModelImplToJson(_$PriceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'price': instance.price,
      'qty': instance.qty,
      'quoteQty': instance.quoteQty,
      'isBuyerMaker': instance.isBuyerMaker,
    };
