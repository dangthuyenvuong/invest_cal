// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FeatureSetting _$FeatureSettingFromJson(Map<String, dynamic> json) {
  return _FeatureSetting.fromJson(json);
}

/// @nodoc
mixin _$FeatureSetting {
  FeatureType get featureType => throw _privateConstructorUsedError;
  int get leverage => throw _privateConstructorUsedError;

  /// Serializes this FeatureSetting to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FeatureSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FeatureSettingCopyWith<FeatureSetting> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeatureSettingCopyWith<$Res> {
  factory $FeatureSettingCopyWith(
    FeatureSetting value,
    $Res Function(FeatureSetting) then,
  ) = _$FeatureSettingCopyWithImpl<$Res, FeatureSetting>;
  @useResult
  $Res call({FeatureType featureType, int leverage});
}

/// @nodoc
class _$FeatureSettingCopyWithImpl<$Res, $Val extends FeatureSetting>
    implements $FeatureSettingCopyWith<$Res> {
  _$FeatureSettingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FeatureSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? featureType = null, Object? leverage = null}) {
    return _then(
      _value.copyWith(
            featureType: null == featureType
                ? _value.featureType
                : featureType // ignore: cast_nullable_to_non_nullable
                      as FeatureType,
            leverage: null == leverage
                ? _value.leverage
                : leverage // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FeatureSettingImplCopyWith<$Res>
    implements $FeatureSettingCopyWith<$Res> {
  factory _$$FeatureSettingImplCopyWith(
    _$FeatureSettingImpl value,
    $Res Function(_$FeatureSettingImpl) then,
  ) = __$$FeatureSettingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({FeatureType featureType, int leverage});
}

/// @nodoc
class __$$FeatureSettingImplCopyWithImpl<$Res>
    extends _$FeatureSettingCopyWithImpl<$Res, _$FeatureSettingImpl>
    implements _$$FeatureSettingImplCopyWith<$Res> {
  __$$FeatureSettingImplCopyWithImpl(
    _$FeatureSettingImpl _value,
    $Res Function(_$FeatureSettingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FeatureSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? featureType = null, Object? leverage = null}) {
    return _then(
      _$FeatureSettingImpl(
        featureType: null == featureType
            ? _value.featureType
            : featureType // ignore: cast_nullable_to_non_nullable
                  as FeatureType,
        leverage: null == leverage
            ? _value.leverage
            : leverage // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FeatureSettingImpl implements _FeatureSetting {
  _$FeatureSettingImpl({required this.featureType, required this.leverage});

  factory _$FeatureSettingImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeatureSettingImplFromJson(json);

  @override
  final FeatureType featureType;
  @override
  final int leverage;

  @override
  String toString() {
    return 'FeatureSetting(featureType: $featureType, leverage: $leverage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeatureSettingImpl &&
            (identical(other.featureType, featureType) ||
                other.featureType == featureType) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, featureType, leverage);

  /// Create a copy of FeatureSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FeatureSettingImplCopyWith<_$FeatureSettingImpl> get copyWith =>
      __$$FeatureSettingImplCopyWithImpl<_$FeatureSettingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FeatureSettingImplToJson(this);
  }
}

abstract class _FeatureSetting implements FeatureSetting {
  factory _FeatureSetting({
    required final FeatureType featureType,
    required final int leverage,
  }) = _$FeatureSettingImpl;

  factory _FeatureSetting.fromJson(Map<String, dynamic> json) =
      _$FeatureSettingImpl.fromJson;

  @override
  FeatureType get featureType;
  @override
  int get leverage;

  /// Create a copy of FeatureSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FeatureSettingImplCopyWith<_$FeatureSettingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FeatureInput _$FeatureInputFromJson(Map<String, dynamic> json) {
  return _FeatureInput.fromJson(json);
}

/// @nodoc
mixin _$FeatureInput {
  double get size => throw _privateConstructorUsedError;
  double get margin => throw _privateConstructorUsedError;
  double get volume => throw _privateConstructorUsedError;
  int get percent => throw _privateConstructorUsedError;
  double get takeProfit => throw _privateConstructorUsedError;
  double get stopLoss => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;

  /// Serializes this FeatureInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FeatureInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FeatureInputCopyWith<FeatureInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeatureInputCopyWith<$Res> {
  factory $FeatureInputCopyWith(
    FeatureInput value,
    $Res Function(FeatureInput) then,
  ) = _$FeatureInputCopyWithImpl<$Res, FeatureInput>;
  @useResult
  $Res call({
    double size,
    double margin,
    double volume,
    int percent,
    double takeProfit,
    double stopLoss,
    double balance,
  });
}

/// @nodoc
class _$FeatureInputCopyWithImpl<$Res, $Val extends FeatureInput>
    implements $FeatureInputCopyWith<$Res> {
  _$FeatureInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FeatureInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? margin = null,
    Object? volume = null,
    Object? percent = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
    Object? balance = null,
  }) {
    return _then(
      _value.copyWith(
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as double,
            margin: null == margin
                ? _value.margin
                : margin // ignore: cast_nullable_to_non_nullable
                      as double,
            volume: null == volume
                ? _value.volume
                : volume // ignore: cast_nullable_to_non_nullable
                      as double,
            percent: null == percent
                ? _value.percent
                : percent // ignore: cast_nullable_to_non_nullable
                      as int,
            takeProfit: null == takeProfit
                ? _value.takeProfit
                : takeProfit // ignore: cast_nullable_to_non_nullable
                      as double,
            stopLoss: null == stopLoss
                ? _value.stopLoss
                : stopLoss // ignore: cast_nullable_to_non_nullable
                      as double,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FeatureInputImplCopyWith<$Res>
    implements $FeatureInputCopyWith<$Res> {
  factory _$$FeatureInputImplCopyWith(
    _$FeatureInputImpl value,
    $Res Function(_$FeatureInputImpl) then,
  ) = __$$FeatureInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double size,
    double margin,
    double volume,
    int percent,
    double takeProfit,
    double stopLoss,
    double balance,
  });
}

/// @nodoc
class __$$FeatureInputImplCopyWithImpl<$Res>
    extends _$FeatureInputCopyWithImpl<$Res, _$FeatureInputImpl>
    implements _$$FeatureInputImplCopyWith<$Res> {
  __$$FeatureInputImplCopyWithImpl(
    _$FeatureInputImpl _value,
    $Res Function(_$FeatureInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FeatureInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? margin = null,
    Object? volume = null,
    Object? percent = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
    Object? balance = null,
  }) {
    return _then(
      _$FeatureInputImpl(
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as double,
        margin: null == margin
            ? _value.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as double,
        volume: null == volume
            ? _value.volume
            : volume // ignore: cast_nullable_to_non_nullable
                  as double,
        percent: null == percent
            ? _value.percent
            : percent // ignore: cast_nullable_to_non_nullable
                  as int,
        takeProfit: null == takeProfit
            ? _value.takeProfit
            : takeProfit // ignore: cast_nullable_to_non_nullable
                  as double,
        stopLoss: null == stopLoss
            ? _value.stopLoss
            : stopLoss // ignore: cast_nullable_to_non_nullable
                  as double,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FeatureInputImpl implements _FeatureInput {
  _$FeatureInputImpl({
    this.size = 0,
    this.margin = 0,
    this.volume = 0,
    this.percent = 0,
    this.takeProfit = 0,
    this.stopLoss = 0,
    this.balance = 0,
  });

  factory _$FeatureInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeatureInputImplFromJson(json);

  @override
  @JsonKey()
  final double size;
  @override
  @JsonKey()
  final double margin;
  @override
  @JsonKey()
  final double volume;
  @override
  @JsonKey()
  final int percent;
  @override
  @JsonKey()
  final double takeProfit;
  @override
  @JsonKey()
  final double stopLoss;
  @override
  @JsonKey()
  final double balance;

  @override
  String toString() {
    return 'FeatureInput(size: $size, margin: $margin, volume: $volume, percent: $percent, takeProfit: $takeProfit, stopLoss: $stopLoss, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeatureInputImpl &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.margin, margin) || other.margin == margin) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    size,
    margin,
    volume,
    percent,
    takeProfit,
    stopLoss,
    balance,
  );

  /// Create a copy of FeatureInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FeatureInputImplCopyWith<_$FeatureInputImpl> get copyWith =>
      __$$FeatureInputImplCopyWithImpl<_$FeatureInputImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeatureInputImplToJson(this);
  }
}

abstract class _FeatureInput implements FeatureInput {
  factory _FeatureInput({
    final double size,
    final double margin,
    final double volume,
    final int percent,
    final double takeProfit,
    final double stopLoss,
    final double balance,
  }) = _$FeatureInputImpl;

  factory _FeatureInput.fromJson(Map<String, dynamic> json) =
      _$FeatureInputImpl.fromJson;

  @override
  double get size;
  @override
  double get margin;
  @override
  double get volume;
  @override
  int get percent;
  @override
  double get takeProfit;
  @override
  double get stopLoss;
  @override
  double get balance;

  /// Create a copy of FeatureInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FeatureInputImplCopyWith<_$FeatureInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
