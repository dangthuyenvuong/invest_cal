import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invest_cal/table_builder/table_schema.dart';

part 'model.freezed.dart';
part 'model.g.dart';

enum FeatureType { cross, isolated }

@freezed
class FeatureSetting with _$FeatureSetting {
  factory FeatureSetting({
    required FeatureType featureType,
    required int leverage,
  }) = _FeatureSetting;

  factory FeatureSetting.fromJson(Map<String, dynamic> json) =>
      _$FeatureSettingFromJson(json);
}

@freezed
class FeatureInput with _$FeatureInput {
  factory FeatureInput({
    @Default(0) double size,
    @Default(0) double margin,
    @Default(0) double volume,
    @Default(0) int percent,
    @Default(0) double takeProfit,
    @Default(0) double stopLoss,
    @Default(0) double balance,
  }) = _FeatureInput;

  factory FeatureInput.fromJson(Map<String, dynamic> json) =>
      _$FeatureInputFromJson(json);
}
