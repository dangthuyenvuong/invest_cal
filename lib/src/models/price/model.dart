import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invest_cal/src/utils/number.dart';

part 'model.freezed.dart';
part 'model.g.dart';

@freezed
class PriceModel with _$PriceModel {
  const factory PriceModel({
    required int id,
    required String price,
    required String qty,
    required String quoteQty,
    required bool isBuyerMaker,
  }) = _PriceModel;

  factory PriceModel.fromJson(Map<String, dynamic> json) =>
      _$PriceModelFromJson(json);
}

class PriceConverter extends JsonConverter<String, String> {
  const PriceConverter();
  // Hàm chuyển đổi từ int -> bool
  @override
  String fromJson(dynamic json) => formatMoney(double.parse(json)).text;

  @override
  String toJson(dynamic object) => object.toString();
}
