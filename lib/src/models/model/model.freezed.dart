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

CompoundInterestModel _$CompoundInterestModelFromJson(
  Map<String, dynamic> json,
) {
  return _CompoundInterestModel.fromJson(json);
}

/// @nodoc
mixin _$CompoundInterestModel {
  double get capital => throw _privateConstructorUsedError;
  set capital(double value) => throw _privateConstructorUsedError;
  double get interest => throw _privateConstructorUsedError;
  set interest(double value) => throw _privateConstructorUsedError;
  int get days => throw _privateConstructorUsedError;
  set days(int value) => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  set startDate(DateTime value) => throw _privateConstructorUsedError;

  /// Serializes this CompoundInterestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompoundInterestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompoundInterestModelCopyWith<CompoundInterestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompoundInterestModelCopyWith<$Res> {
  factory $CompoundInterestModelCopyWith(
    CompoundInterestModel value,
    $Res Function(CompoundInterestModel) then,
  ) = _$CompoundInterestModelCopyWithImpl<$Res, CompoundInterestModel>;
  @useResult
  $Res call({double capital, double interest, int days, DateTime startDate});
}

/// @nodoc
class _$CompoundInterestModelCopyWithImpl<
  $Res,
  $Val extends CompoundInterestModel
>
    implements $CompoundInterestModelCopyWith<$Res> {
  _$CompoundInterestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompoundInterestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? capital = null,
    Object? interest = null,
    Object? days = null,
    Object? startDate = null,
  }) {
    return _then(
      _value.copyWith(
            capital: null == capital
                ? _value.capital
                : capital // ignore: cast_nullable_to_non_nullable
                      as double,
            interest: null == interest
                ? _value.interest
                : interest // ignore: cast_nullable_to_non_nullable
                      as double,
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as int,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CompoundInterestModelImplCopyWith<$Res>
    implements $CompoundInterestModelCopyWith<$Res> {
  factory _$$CompoundInterestModelImplCopyWith(
    _$CompoundInterestModelImpl value,
    $Res Function(_$CompoundInterestModelImpl) then,
  ) = __$$CompoundInterestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double capital, double interest, int days, DateTime startDate});
}

/// @nodoc
class __$$CompoundInterestModelImplCopyWithImpl<$Res>
    extends
        _$CompoundInterestModelCopyWithImpl<$Res, _$CompoundInterestModelImpl>
    implements _$$CompoundInterestModelImplCopyWith<$Res> {
  __$$CompoundInterestModelImplCopyWithImpl(
    _$CompoundInterestModelImpl _value,
    $Res Function(_$CompoundInterestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CompoundInterestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? capital = null,
    Object? interest = null,
    Object? days = null,
    Object? startDate = null,
  }) {
    return _then(
      _$CompoundInterestModelImpl(
        capital: null == capital
            ? _value.capital
            : capital // ignore: cast_nullable_to_non_nullable
                  as double,
        interest: null == interest
            ? _value.interest
            : interest // ignore: cast_nullable_to_non_nullable
                  as double,
        days: null == days
            ? _value.days
            : days // ignore: cast_nullable_to_non_nullable
                  as int,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CompoundInterestModelImpl implements _CompoundInterestModel {
  _$CompoundInterestModelImpl({
    required this.capital,
    required this.interest,
    required this.days,
    required this.startDate,
  });

  factory _$CompoundInterestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompoundInterestModelImplFromJson(json);

  @override
  double capital;
  @override
  double interest;
  @override
  int days;
  @override
  DateTime startDate;

  @override
  String toString() {
    return 'CompoundInterestModel(capital: $capital, interest: $interest, days: $days, startDate: $startDate)';
  }

  /// Create a copy of CompoundInterestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompoundInterestModelImplCopyWith<_$CompoundInterestModelImpl>
  get copyWith =>
      __$$CompoundInterestModelImplCopyWithImpl<_$CompoundInterestModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CompoundInterestModelImplToJson(this);
  }
}

abstract class _CompoundInterestModel implements CompoundInterestModel {
  factory _CompoundInterestModel({
    required double capital,
    required double interest,
    required int days,
    required DateTime startDate,
  }) = _$CompoundInterestModelImpl;

  factory _CompoundInterestModel.fromJson(Map<String, dynamic> json) =
      _$CompoundInterestModelImpl.fromJson;

  @override
  double get capital;
  set capital(double value);
  @override
  double get interest;
  set interest(double value);
  @override
  int get days;
  set days(int value);
  @override
  DateTime get startDate;
  set startDate(DateTime value);

  /// Create a copy of CompoundInterestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompoundInterestModelImplCopyWith<_$CompoundInterestModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TradeCommandByDate _$TradeCommandByDateFromJson(Map<String, dynamic> json) {
  return _TradeCommandByDate.fromJson(json);
}

/// @nodoc
mixin _$TradeCommandByDate {
  DateTime get date => throw _privateConstructorUsedError;
  set date(DateTime value) => throw _privateConstructorUsedError;
  List<TradeCommand> get trades => throw _privateConstructorUsedError;
  set trades(List<TradeCommand> value) => throw _privateConstructorUsedError;
  double get pnl => throw _privateConstructorUsedError;
  set pnl(double value) => throw _privateConstructorUsedError;

  /// Serializes this TradeCommandByDate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TradeCommandByDate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TradeCommandByDateCopyWith<TradeCommandByDate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TradeCommandByDateCopyWith<$Res> {
  factory $TradeCommandByDateCopyWith(
    TradeCommandByDate value,
    $Res Function(TradeCommandByDate) then,
  ) = _$TradeCommandByDateCopyWithImpl<$Res, TradeCommandByDate>;
  @useResult
  $Res call({DateTime date, List<TradeCommand> trades, double pnl});
}

/// @nodoc
class _$TradeCommandByDateCopyWithImpl<$Res, $Val extends TradeCommandByDate>
    implements $TradeCommandByDateCopyWith<$Res> {
  _$TradeCommandByDateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TradeCommandByDate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? trades = null, Object? pnl = null}) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            trades: null == trades
                ? _value.trades
                : trades // ignore: cast_nullable_to_non_nullable
                      as List<TradeCommand>,
            pnl: null == pnl
                ? _value.pnl
                : pnl // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TradeCommandByDateImplCopyWith<$Res>
    implements $TradeCommandByDateCopyWith<$Res> {
  factory _$$TradeCommandByDateImplCopyWith(
    _$TradeCommandByDateImpl value,
    $Res Function(_$TradeCommandByDateImpl) then,
  ) = __$$TradeCommandByDateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, List<TradeCommand> trades, double pnl});
}

/// @nodoc
class __$$TradeCommandByDateImplCopyWithImpl<$Res>
    extends _$TradeCommandByDateCopyWithImpl<$Res, _$TradeCommandByDateImpl>
    implements _$$TradeCommandByDateImplCopyWith<$Res> {
  __$$TradeCommandByDateImplCopyWithImpl(
    _$TradeCommandByDateImpl _value,
    $Res Function(_$TradeCommandByDateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TradeCommandByDate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? trades = null, Object? pnl = null}) {
    return _then(
      _$TradeCommandByDateImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        trades: null == trades
            ? _value.trades
            : trades // ignore: cast_nullable_to_non_nullable
                  as List<TradeCommand>,
        pnl: null == pnl
            ? _value.pnl
            : pnl // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TradeCommandByDateImpl implements _TradeCommandByDate {
  _$TradeCommandByDateImpl({
    required this.date,
    required this.trades,
    required this.pnl,
  });

  factory _$TradeCommandByDateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TradeCommandByDateImplFromJson(json);

  @override
  DateTime date;
  @override
  List<TradeCommand> trades;
  @override
  double pnl;

  @override
  String toString() {
    return 'TradeCommandByDate(date: $date, trades: $trades, pnl: $pnl)';
  }

  /// Create a copy of TradeCommandByDate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TradeCommandByDateImplCopyWith<_$TradeCommandByDateImpl> get copyWith =>
      __$$TradeCommandByDateImplCopyWithImpl<_$TradeCommandByDateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TradeCommandByDateImplToJson(this);
  }
}

abstract class _TradeCommandByDate implements TradeCommandByDate {
  factory _TradeCommandByDate({
    required DateTime date,
    required List<TradeCommand> trades,
    required double pnl,
  }) = _$TradeCommandByDateImpl;

  factory _TradeCommandByDate.fromJson(Map<String, dynamic> json) =
      _$TradeCommandByDateImpl.fromJson;

  @override
  DateTime get date;
  set date(DateTime value);
  @override
  List<TradeCommand> get trades;
  set trades(List<TradeCommand> value);
  @override
  double get pnl;
  set pnl(double value);

  /// Create a copy of TradeCommandByDate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TradeCommandByDateImplCopyWith<_$TradeCommandByDateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
