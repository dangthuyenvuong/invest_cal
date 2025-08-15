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

ExhangeInfo _$ExhangeInfoFromJson(Map<String, dynamic> json) {
  return _ExhangeInfo.fromJson(json);
}

/// @nodoc
mixin _$ExhangeInfo {
  String get symbol => throw _privateConstructorUsedError;

  /// Serializes this ExhangeInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExhangeInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExhangeInfoCopyWith<ExhangeInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExhangeInfoCopyWith<$Res> {
  factory $ExhangeInfoCopyWith(
    ExhangeInfo value,
    $Res Function(ExhangeInfo) then,
  ) = _$ExhangeInfoCopyWithImpl<$Res, ExhangeInfo>;
  @useResult
  $Res call({String symbol});
}

/// @nodoc
class _$ExhangeInfoCopyWithImpl<$Res, $Val extends ExhangeInfo>
    implements $ExhangeInfoCopyWith<$Res> {
  _$ExhangeInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExhangeInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? symbol = null}) {
    return _then(
      _value.copyWith(
            symbol: null == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExhangeInfoImplCopyWith<$Res>
    implements $ExhangeInfoCopyWith<$Res> {
  factory _$$ExhangeInfoImplCopyWith(
    _$ExhangeInfoImpl value,
    $Res Function(_$ExhangeInfoImpl) then,
  ) = __$$ExhangeInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String symbol});
}

/// @nodoc
class __$$ExhangeInfoImplCopyWithImpl<$Res>
    extends _$ExhangeInfoCopyWithImpl<$Res, _$ExhangeInfoImpl>
    implements _$$ExhangeInfoImplCopyWith<$Res> {
  __$$ExhangeInfoImplCopyWithImpl(
    _$ExhangeInfoImpl _value,
    $Res Function(_$ExhangeInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExhangeInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? symbol = null}) {
    return _then(
      _$ExhangeInfoImpl(
        symbol: null == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExhangeInfoImpl implements _ExhangeInfo {
  _$ExhangeInfoImpl({required this.symbol});

  factory _$ExhangeInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExhangeInfoImplFromJson(json);

  @override
  final String symbol;

  @override
  String toString() {
    return 'ExhangeInfo(symbol: $symbol)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExhangeInfoImpl &&
            (identical(other.symbol, symbol) || other.symbol == symbol));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, symbol);

  /// Create a copy of ExhangeInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExhangeInfoImplCopyWith<_$ExhangeInfoImpl> get copyWith =>
      __$$ExhangeInfoImplCopyWithImpl<_$ExhangeInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExhangeInfoImplToJson(this);
  }
}

abstract class _ExhangeInfo implements ExhangeInfo {
  factory _ExhangeInfo({required final String symbol}) = _$ExhangeInfoImpl;

  factory _ExhangeInfo.fromJson(Map<String, dynamic> json) =
      _$ExhangeInfoImpl.fromJson;

  @override
  String get symbol;

  /// Create a copy of ExhangeInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExhangeInfoImplCopyWith<_$ExhangeInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Price24h _$Price24hFromJson(Map<String, dynamic> json) {
  return _Price24h.fromJson(json);
}

/// @nodoc
mixin _$Price24h {
  String get symbol => throw _privateConstructorUsedError;
  set symbol(String value) => throw _privateConstructorUsedError;
  @PriceConverter()
  double get priceChangePercent => throw _privateConstructorUsedError;
  @PriceConverter()
  set priceChangePercent(double value) => throw _privateConstructorUsedError;
  @PriceConverter()
  double get lastPrice => throw _privateConstructorUsedError;
  @PriceConverter()
  set lastPrice(double value) => throw _privateConstructorUsedError;
  @PriceConverter()
  double get quoteVolume => throw _privateConstructorUsedError;
  @PriceConverter()
  set quoteVolume(double value) => throw _privateConstructorUsedError;
  bool get isFavorite => throw _privateConstructorUsedError;
  set isFavorite(bool value) => throw _privateConstructorUsedError;

  /// Serializes this Price24h to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Price24h
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $Price24hCopyWith<Price24h> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Price24hCopyWith<$Res> {
  factory $Price24hCopyWith(Price24h value, $Res Function(Price24h) then) =
      _$Price24hCopyWithImpl<$Res, Price24h>;
  @useResult
  $Res call({
    String symbol,
    @PriceConverter() double priceChangePercent,
    @PriceConverter() double lastPrice,
    @PriceConverter() double quoteVolume,
    bool isFavorite,
  });
}

/// @nodoc
class _$Price24hCopyWithImpl<$Res, $Val extends Price24h>
    implements $Price24hCopyWith<$Res> {
  _$Price24hCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Price24h
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? priceChangePercent = null,
    Object? lastPrice = null,
    Object? quoteVolume = null,
    Object? isFavorite = null,
  }) {
    return _then(
      _value.copyWith(
            symbol: null == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String,
            priceChangePercent: null == priceChangePercent
                ? _value.priceChangePercent
                : priceChangePercent // ignore: cast_nullable_to_non_nullable
                      as double,
            lastPrice: null == lastPrice
                ? _value.lastPrice
                : lastPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            quoteVolume: null == quoteVolume
                ? _value.quoteVolume
                : quoteVolume // ignore: cast_nullable_to_non_nullable
                      as double,
            isFavorite: null == isFavorite
                ? _value.isFavorite
                : isFavorite // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$Price24hImplCopyWith<$Res>
    implements $Price24hCopyWith<$Res> {
  factory _$$Price24hImplCopyWith(
    _$Price24hImpl value,
    $Res Function(_$Price24hImpl) then,
  ) = __$$Price24hImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String symbol,
    @PriceConverter() double priceChangePercent,
    @PriceConverter() double lastPrice,
    @PriceConverter() double quoteVolume,
    bool isFavorite,
  });
}

/// @nodoc
class __$$Price24hImplCopyWithImpl<$Res>
    extends _$Price24hCopyWithImpl<$Res, _$Price24hImpl>
    implements _$$Price24hImplCopyWith<$Res> {
  __$$Price24hImplCopyWithImpl(
    _$Price24hImpl _value,
    $Res Function(_$Price24hImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Price24h
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? priceChangePercent = null,
    Object? lastPrice = null,
    Object? quoteVolume = null,
    Object? isFavorite = null,
  }) {
    return _then(
      _$Price24hImpl(
        symbol: null == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String,
        priceChangePercent: null == priceChangePercent
            ? _value.priceChangePercent
            : priceChangePercent // ignore: cast_nullable_to_non_nullable
                  as double,
        lastPrice: null == lastPrice
            ? _value.lastPrice
            : lastPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        quoteVolume: null == quoteVolume
            ? _value.quoteVolume
            : quoteVolume // ignore: cast_nullable_to_non_nullable
                  as double,
        isFavorite: null == isFavorite
            ? _value.isFavorite
            : isFavorite // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$Price24hImpl implements _Price24h {
  _$Price24hImpl({
    required this.symbol,
    @PriceConverter() required this.priceChangePercent,
    @PriceConverter() required this.lastPrice,
    @PriceConverter() required this.quoteVolume,
    this.isFavorite = false,
  });

  factory _$Price24hImpl.fromJson(Map<String, dynamic> json) =>
      _$$Price24hImplFromJson(json);

  @override
  String symbol;
  @override
  @PriceConverter()
  double priceChangePercent;
  @override
  @PriceConverter()
  double lastPrice;
  @override
  @PriceConverter()
  double quoteVolume;
  @override
  @JsonKey()
  bool isFavorite;

  @override
  String toString() {
    return 'Price24h(symbol: $symbol, priceChangePercent: $priceChangePercent, lastPrice: $lastPrice, quoteVolume: $quoteVolume, isFavorite: $isFavorite)';
  }

  /// Create a copy of Price24h
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$Price24hImplCopyWith<_$Price24hImpl> get copyWith =>
      __$$Price24hImplCopyWithImpl<_$Price24hImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Price24hImplToJson(this);
  }
}

abstract class _Price24h implements Price24h {
  factory _Price24h({
    required String symbol,
    @PriceConverter() required double priceChangePercent,
    @PriceConverter() required double lastPrice,
    @PriceConverter() required double quoteVolume,
    bool isFavorite,
  }) = _$Price24hImpl;

  factory _Price24h.fromJson(Map<String, dynamic> json) =
      _$Price24hImpl.fromJson;

  @override
  String get symbol;
  set symbol(String value);
  @override
  @PriceConverter()
  double get priceChangePercent;
  @PriceConverter()
  set priceChangePercent(double value);
  @override
  @PriceConverter()
  double get lastPrice;
  @PriceConverter()
  set lastPrice(double value);
  @override
  @PriceConverter()
  double get quoteVolume;
  @PriceConverter()
  set quoteVolume(double value);
  @override
  bool get isFavorite;
  set isFavorite(bool value);

  /// Create a copy of Price24h
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$Price24hImplCopyWith<_$Price24hImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
