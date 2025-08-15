// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExhangeInfoImpl _$$ExhangeInfoImplFromJson(Map json) =>
    $checkedCreate(r'_$ExhangeInfoImpl', json, ($checkedConvert) {
      final val = _$ExhangeInfoImpl(
        symbol: $checkedConvert('symbol', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$$ExhangeInfoImplToJson(_$ExhangeInfoImpl instance) =>
    <String, dynamic>{'symbol': instance.symbol};

_$Price24hImpl _$$Price24hImplFromJson(Map json) =>
    $checkedCreate(r'_$Price24hImpl', json, ($checkedConvert) {
      final val = _$Price24hImpl(
        symbol: $checkedConvert('symbol', (v) => v as String),
        priceChangePercent: $checkedConvert(
          'priceChangePercent',
          (v) => const PriceConverter().fromJson(v as String),
        ),
        lastPrice: $checkedConvert(
          'lastPrice',
          (v) => const PriceConverter().fromJson(v as String),
        ),
        quoteVolume: $checkedConvert(
          'quoteVolume',
          (v) => const PriceConverter().fromJson(v as String),
        ),
        isFavorite: $checkedConvert('isFavorite', (v) => v as bool? ?? false),
      );
      return val;
    });

Map<String, dynamic> _$$Price24hImplToJson(_$Price24hImpl instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'priceChangePercent': const PriceConverter().toJson(
        instance.priceChangePercent,
      ),
      'lastPrice': const PriceConverter().toJson(instance.lastPrice),
      'quoteVolume': const PriceConverter().toJson(instance.quoteVolume),
      'isFavorite': instance.isFavorite,
    };
