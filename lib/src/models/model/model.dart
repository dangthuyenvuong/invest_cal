import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/table_builder/table_schema.dart';

part 'model.freezed.dart';
part 'model.g.dart';


@unfreezed
class CompoundInterestModel with _$CompoundInterestModel {
  factory CompoundInterestModel({
    required double capital,
    required double interest,
    required int days,
    required DateTime startDate,
  }) = _CompoundInterestModel;

  factory CompoundInterestModel.fromJson(Map<String, dynamic> json) =>
      _$CompoundInterestModelFromJson(json);
}


@unfreezed
class TradeCommandByDate with _$TradeCommandByDate {
  factory TradeCommandByDate({
    required DateTime date,
    required List<TradeCommand> trades,
    required double pnl,
  }) = _TradeCommandByDate;

  factory TradeCommandByDate.fromJson(Map<String, dynamic> json) =>
      _$TradeCommandByDateFromJson(json);
}