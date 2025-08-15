import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invest_cal/table_builder/table_schema.dart';

part 'model.freezed.dart';
part 'model.g.dart';

@freezed
class ExhangeInfo with _$ExhangeInfo {
  factory ExhangeInfo({required String symbol}) = _ExhangeInfo;

  factory ExhangeInfo.fromJson(Map<String, dynamic> json) =>
      _$ExhangeInfoFromJson(json);
}

@unfreezed
class Price24h with _$Price24h {
  factory Price24h({
    required String symbol,
    @PriceConverter() required double priceChangePercent,
    @PriceConverter() required double lastPrice,
    @PriceConverter() required double quoteVolume,
    @Default(false) bool isFavorite,
  }) = _Price24h;

  factory Price24h.fromJson(Map<String, dynamic> json) =>
      _$Price24hFromJson(json);
}

class PriceConverter extends JsonConverter<double, String> {
  const PriceConverter();

  @override
  double fromJson(String json) => double.tryParse(json) ?? 0;

  @override
  String toJson(double object) => object.toString();
}

// @unfreezed
// class Price24h with _$Price24h {
//   factory Price24h({
//     required String symbol,
//     required double price,
//     required bool isFavorite,
//   }) = _Price24h;

//   factory Price24h.fromJson(Map<String, dynamic> json) =>
//       _$Price24hFromJson(json);
// }
