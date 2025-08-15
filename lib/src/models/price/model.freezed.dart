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

PriceModel _$PriceModelFromJson(Map<String, dynamic> json) {
  return _PriceModel.fromJson(json);
}

/// @nodoc
mixin _$PriceModel {
  int get id => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  String get qty => throw _privateConstructorUsedError;
  String get quoteQty => throw _privateConstructorUsedError;
  bool get isBuyerMaker => throw _privateConstructorUsedError;

  /// Serializes this PriceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PriceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PriceModelCopyWith<PriceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PriceModelCopyWith<$Res> {
  factory $PriceModelCopyWith(
    PriceModel value,
    $Res Function(PriceModel) then,
  ) = _$PriceModelCopyWithImpl<$Res, PriceModel>;
  @useResult
  $Res call({
    int id,
    String price,
    String qty,
    String quoteQty,
    bool isBuyerMaker,
  });
}

/// @nodoc
class _$PriceModelCopyWithImpl<$Res, $Val extends PriceModel>
    implements $PriceModelCopyWith<$Res> {
  _$PriceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PriceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? price = null,
    Object? qty = null,
    Object? quoteQty = null,
    Object? isBuyerMaker = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as String,
            qty: null == qty
                ? _value.qty
                : qty // ignore: cast_nullable_to_non_nullable
                      as String,
            quoteQty: null == quoteQty
                ? _value.quoteQty
                : quoteQty // ignore: cast_nullable_to_non_nullable
                      as String,
            isBuyerMaker: null == isBuyerMaker
                ? _value.isBuyerMaker
                : isBuyerMaker // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PriceModelImplCopyWith<$Res>
    implements $PriceModelCopyWith<$Res> {
  factory _$$PriceModelImplCopyWith(
    _$PriceModelImpl value,
    $Res Function(_$PriceModelImpl) then,
  ) = __$$PriceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String price,
    String qty,
    String quoteQty,
    bool isBuyerMaker,
  });
}

/// @nodoc
class __$$PriceModelImplCopyWithImpl<$Res>
    extends _$PriceModelCopyWithImpl<$Res, _$PriceModelImpl>
    implements _$$PriceModelImplCopyWith<$Res> {
  __$$PriceModelImplCopyWithImpl(
    _$PriceModelImpl _value,
    $Res Function(_$PriceModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PriceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? price = null,
    Object? qty = null,
    Object? quoteQty = null,
    Object? isBuyerMaker = null,
  }) {
    return _then(
      _$PriceModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as String,
        qty: null == qty
            ? _value.qty
            : qty // ignore: cast_nullable_to_non_nullable
                  as String,
        quoteQty: null == quoteQty
            ? _value.quoteQty
            : quoteQty // ignore: cast_nullable_to_non_nullable
                  as String,
        isBuyerMaker: null == isBuyerMaker
            ? _value.isBuyerMaker
            : isBuyerMaker // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PriceModelImpl implements _PriceModel {
  const _$PriceModelImpl({
    required this.id,
    required this.price,
    required this.qty,
    required this.quoteQty,
    required this.isBuyerMaker,
  });

  factory _$PriceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PriceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String price;
  @override
  final String qty;
  @override
  final String quoteQty;
  @override
  final bool isBuyerMaker;

  @override
  String toString() {
    return 'PriceModel(id: $id, price: $price, qty: $qty, quoteQty: $quoteQty, isBuyerMaker: $isBuyerMaker)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PriceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.quoteQty, quoteQty) ||
                other.quoteQty == quoteQty) &&
            (identical(other.isBuyerMaker, isBuyerMaker) ||
                other.isBuyerMaker == isBuyerMaker));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, price, qty, quoteQty, isBuyerMaker);

  /// Create a copy of PriceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PriceModelImplCopyWith<_$PriceModelImpl> get copyWith =>
      __$$PriceModelImplCopyWithImpl<_$PriceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PriceModelImplToJson(this);
  }
}

abstract class _PriceModel implements PriceModel {
  const factory _PriceModel({
    required final int id,
    required final String price,
    required final String qty,
    required final String quoteQty,
    required final bool isBuyerMaker,
  }) = _$PriceModelImpl;

  factory _PriceModel.fromJson(Map<String, dynamic> json) =
      _$PriceModelImpl.fromJson;

  @override
  int get id;
  @override
  String get price;
  @override
  String get qty;
  @override
  String get quoteQty;
  @override
  bool get isBuyerMaker;

  /// Create a copy of PriceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PriceModelImplCopyWith<_$PriceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
