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

Command _$CommandFromJson(Map<String, dynamic> json) {
  return _Command.fromJson(json);
}

/// @nodoc
mixin _$Command {
  String get id => throw _privateConstructorUsedError;
  set id(String value) => throw _privateConstructorUsedError;
  double get size => throw _privateConstructorUsedError;
  set size(double value) => throw _privateConstructorUsedError;
  double get margin => throw _privateConstructorUsedError;
  set margin(double value) => throw _privateConstructorUsedError;
  double get entryPrice => throw _privateConstructorUsedError;
  set entryPrice(double value) => throw _privateConstructorUsedError;
  double get leverage => throw _privateConstructorUsedError;
  set leverage(double value) => throw _privateConstructorUsedError;
  CommandStatus get status => throw _privateConstructorUsedError;
  set status(CommandStatus value) => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  set isActive(bool value) => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  set enabled(bool value) => throw _privateConstructorUsedError;
  bool get isLocked => throw _privateConstructorUsedError;
  set isLocked(bool value) => throw _privateConstructorUsedError;
  double get cryptoAmount => throw _privateConstructorUsedError;
  set cryptoAmount(double value) => throw _privateConstructorUsedError;
  double get priceAvg => throw _privateConstructorUsedError;
  set priceAvg(double value) => throw _privateConstructorUsedError;
  double get takeProfit => throw _privateConstructorUsedError;
  set takeProfit(double value) => throw _privateConstructorUsedError;
  double get pnl => throw _privateConstructorUsedError;
  set pnl(double value) => throw _privateConstructorUsedError;
  double get liqPrice => throw _privateConstructorUsedError;
  set liqPrice(double value) => throw _privateConstructorUsedError;
  bool get isExpanded => throw _privateConstructorUsedError;
  set isExpanded(bool value) => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  dynamic Function()? get listener => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  set listener(dynamic Function()? value) => throw _privateConstructorUsedError;

  /// Serializes this Command to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Command
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommandCopyWith<Command> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommandCopyWith<$Res> {
  factory $CommandCopyWith(Command value, $Res Function(Command) then) =
      _$CommandCopyWithImpl<$Res, Command>;
  @useResult
  $Res call({
    String id,
    double size,
    double margin,
    double entryPrice,
    double leverage,
    CommandStatus status,
    bool isActive,
    bool enabled,
    bool isLocked,
    double cryptoAmount,
    double priceAvg,
    double takeProfit,
    double pnl,
    double liqPrice,
    bool isExpanded,
    @JsonKey(includeFromJson: false, includeToJson: false)
    dynamic Function()? listener,
  });
}

/// @nodoc
class _$CommandCopyWithImpl<$Res, $Val extends Command>
    implements $CommandCopyWith<$Res> {
  _$CommandCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Command
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? size = null,
    Object? margin = null,
    Object? entryPrice = null,
    Object? leverage = null,
    Object? status = null,
    Object? isActive = null,
    Object? enabled = null,
    Object? isLocked = null,
    Object? cryptoAmount = null,
    Object? priceAvg = null,
    Object? takeProfit = null,
    Object? pnl = null,
    Object? liqPrice = null,
    Object? isExpanded = null,
    Object? listener = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as double,
            margin: null == margin
                ? _value.margin
                : margin // ignore: cast_nullable_to_non_nullable
                      as double,
            entryPrice: null == entryPrice
                ? _value.entryPrice
                : entryPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            leverage: null == leverage
                ? _value.leverage
                : leverage // ignore: cast_nullable_to_non_nullable
                      as double,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as CommandStatus,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            isLocked: null == isLocked
                ? _value.isLocked
                : isLocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            cryptoAmount: null == cryptoAmount
                ? _value.cryptoAmount
                : cryptoAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            priceAvg: null == priceAvg
                ? _value.priceAvg
                : priceAvg // ignore: cast_nullable_to_non_nullable
                      as double,
            takeProfit: null == takeProfit
                ? _value.takeProfit
                : takeProfit // ignore: cast_nullable_to_non_nullable
                      as double,
            pnl: null == pnl
                ? _value.pnl
                : pnl // ignore: cast_nullable_to_non_nullable
                      as double,
            liqPrice: null == liqPrice
                ? _value.liqPrice
                : liqPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            isExpanded: null == isExpanded
                ? _value.isExpanded
                : isExpanded // ignore: cast_nullable_to_non_nullable
                      as bool,
            listener: freezed == listener
                ? _value.listener
                : listener // ignore: cast_nullable_to_non_nullable
                      as dynamic Function()?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CommandImplCopyWith<$Res> implements $CommandCopyWith<$Res> {
  factory _$$CommandImplCopyWith(
    _$CommandImpl value,
    $Res Function(_$CommandImpl) then,
  ) = __$$CommandImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    double size,
    double margin,
    double entryPrice,
    double leverage,
    CommandStatus status,
    bool isActive,
    bool enabled,
    bool isLocked,
    double cryptoAmount,
    double priceAvg,
    double takeProfit,
    double pnl,
    double liqPrice,
    bool isExpanded,
    @JsonKey(includeFromJson: false, includeToJson: false)
    dynamic Function()? listener,
  });
}

/// @nodoc
class __$$CommandImplCopyWithImpl<$Res>
    extends _$CommandCopyWithImpl<$Res, _$CommandImpl>
    implements _$$CommandImplCopyWith<$Res> {
  __$$CommandImplCopyWithImpl(
    _$CommandImpl _value,
    $Res Function(_$CommandImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Command
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? size = null,
    Object? margin = null,
    Object? entryPrice = null,
    Object? leverage = null,
    Object? status = null,
    Object? isActive = null,
    Object? enabled = null,
    Object? isLocked = null,
    Object? cryptoAmount = null,
    Object? priceAvg = null,
    Object? takeProfit = null,
    Object? pnl = null,
    Object? liqPrice = null,
    Object? isExpanded = null,
    Object? listener = freezed,
  }) {
    return _then(
      _$CommandImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as double,
        margin: null == margin
            ? _value.margin
            : margin // ignore: cast_nullable_to_non_nullable
                  as double,
        entryPrice: null == entryPrice
            ? _value.entryPrice
            : entryPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        leverage: null == leverage
            ? _value.leverage
            : leverage // ignore: cast_nullable_to_non_nullable
                  as double,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as CommandStatus,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        isLocked: null == isLocked
            ? _value.isLocked
            : isLocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        cryptoAmount: null == cryptoAmount
            ? _value.cryptoAmount
            : cryptoAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        priceAvg: null == priceAvg
            ? _value.priceAvg
            : priceAvg // ignore: cast_nullable_to_non_nullable
                  as double,
        takeProfit: null == takeProfit
            ? _value.takeProfit
            : takeProfit // ignore: cast_nullable_to_non_nullable
                  as double,
        pnl: null == pnl
            ? _value.pnl
            : pnl // ignore: cast_nullable_to_non_nullable
                  as double,
        liqPrice: null == liqPrice
            ? _value.liqPrice
            : liqPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        isExpanded: null == isExpanded
            ? _value.isExpanded
            : isExpanded // ignore: cast_nullable_to_non_nullable
                  as bool,
        listener: freezed == listener
            ? _value.listener
            : listener // ignore: cast_nullable_to_non_nullable
                  as dynamic Function()?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommandImpl implements _Command {
  _$CommandImpl({
    required this.id,
    required this.size,
    required this.margin,
    required this.entryPrice,
    required this.leverage,
    this.status = CommandStatus.created,
    this.isActive = false,
    this.enabled = true,
    this.isLocked = false,
    this.cryptoAmount = 0.0,
    this.priceAvg = 0.0,
    this.takeProfit = 0.0,
    this.pnl = 0.0,
    this.liqPrice = 0.0,
    this.isExpanded = true,
    @JsonKey(includeFromJson: false, includeToJson: false) this.listener = null,
  });

  factory _$CommandImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommandImplFromJson(json);

  @override
  String id;
  @override
  double size;
  @override
  double margin;
  @override
  double entryPrice;
  @override
  double leverage;
  @override
  @JsonKey()
  CommandStatus status;
  @override
  @JsonKey()
  bool isActive;
  @override
  @JsonKey()
  bool enabled;
  @override
  @JsonKey()
  bool isLocked;
  @override
  @JsonKey()
  double cryptoAmount;
  @override
  @JsonKey()
  double priceAvg;
  @override
  @JsonKey()
  double takeProfit;
  @override
  @JsonKey()
  double pnl;
  @override
  @JsonKey()
  double liqPrice;
  @override
  @JsonKey()
  bool isExpanded;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  dynamic Function()? listener;

  @override
  String toString() {
    return 'Command(id: $id, size: $size, margin: $margin, entryPrice: $entryPrice, leverage: $leverage, status: $status, isActive: $isActive, enabled: $enabled, isLocked: $isLocked, cryptoAmount: $cryptoAmount, priceAvg: $priceAvg, takeProfit: $takeProfit, pnl: $pnl, liqPrice: $liqPrice, isExpanded: $isExpanded, listener: $listener)';
  }

  /// Create a copy of Command
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommandImplCopyWith<_$CommandImpl> get copyWith =>
      __$$CommandImplCopyWithImpl<_$CommandImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommandImplToJson(this);
  }
}

abstract class _Command implements Command {
  factory _Command({
    required String id,
    required double size,
    required double margin,
    required double entryPrice,
    required double leverage,
    CommandStatus status,
    bool isActive,
    bool enabled,
    bool isLocked,
    double cryptoAmount,
    double priceAvg,
    double takeProfit,
    double pnl,
    double liqPrice,
    bool isExpanded,
    @JsonKey(includeFromJson: false, includeToJson: false)
    dynamic Function()? listener,
  }) = _$CommandImpl;

  factory _Command.fromJson(Map<String, dynamic> json) = _$CommandImpl.fromJson;

  @override
  String get id;
  set id(String value);
  @override
  double get size;
  set size(double value);
  @override
  double get margin;
  set margin(double value);
  @override
  double get entryPrice;
  set entryPrice(double value);
  @override
  double get leverage;
  set leverage(double value);
  @override
  CommandStatus get status;
  set status(CommandStatus value);
  @override
  bool get isActive;
  set isActive(bool value);
  @override
  bool get enabled;
  set enabled(bool value);
  @override
  bool get isLocked;
  set isLocked(bool value);
  @override
  double get cryptoAmount;
  set cryptoAmount(double value);
  @override
  double get priceAvg;
  set priceAvg(double value);
  @override
  double get takeProfit;
  set takeProfit(double value);
  @override
  double get pnl;
  set pnl(double value);
  @override
  double get liqPrice;
  set liqPrice(double value);
  @override
  bool get isExpanded;
  set isExpanded(bool value);
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  dynamic Function()? get listener;
  @JsonKey(includeFromJson: false, includeToJson: false)
  set listener(dynamic Function()? value);

  /// Create a copy of Command
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommandImplCopyWith<_$CommandImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TradeCommand _$TradeCommandFromJson(Map<String, dynamic> json) {
  return _TradeCommand.fromJson(json);
}

/// @nodoc
mixin _$TradeCommand {
  String get id => throw _privateConstructorUsedError;
  set id(String value) => throw _privateConstructorUsedError;
  String get symbol => throw _privateConstructorUsedError;
  set symbol(String value) => throw _privateConstructorUsedError;
  TradeType get type => throw _privateConstructorUsedError;
  set type(TradeType value) =>
      throw _privateConstructorUsedError; // required double leverage,
  // required double stopPrice,
  List<Command> get commands =>
      throw _privateConstructorUsedError; // required double leverage,
  // required double stopPrice,
  set commands(List<Command> value) =>
      throw _privateConstructorUsedError; // required double size,
  // required double margin,
  // required double liqPrice,
  // required double entryPrice,
  @BooleanConverter()
  bool get isClosed => throw _privateConstructorUsedError; // required double size,
  // required double margin,
  // required double liqPrice,
  // required double entryPrice,
  @BooleanConverter()
  set isClosed(bool value) => throw _privateConstructorUsedError;
  @DateTimeConverter()
  DateTime? get closingDate => throw _privateConstructorUsedError;
  @DateTimeConverter()
  set closingDate(DateTime? value) => throw _privateConstructorUsedError; // @Default(0) double stopPrice,
  //--------------------------------
  double get roi =>
      throw _privateConstructorUsedError; // @Default(0) double stopPrice,
  //--------------------------------
  set roi(double value) => throw _privateConstructorUsedError;
  double get pnl => throw _privateConstructorUsedError;
  set pnl(double value) => throw _privateConstructorUsedError;
  double get marginRatio => throw _privateConstructorUsedError;
  set marginRatio(double value) => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  set note(String value) => throw _privateConstructorUsedError;
  double get exitPrice => throw _privateConstructorUsedError;
  set exitPrice(double value) => throw _privateConstructorUsedError;
  @BooleanConverter()
  bool get isTest => throw _privateConstructorUsedError;
  @BooleanConverter()
  set isTest(bool value) => throw _privateConstructorUsedError;

  /// Serializes this TradeCommand to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TradeCommand
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TradeCommandCopyWith<TradeCommand> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TradeCommandCopyWith<$Res> {
  factory $TradeCommandCopyWith(
    TradeCommand value,
    $Res Function(TradeCommand) then,
  ) = _$TradeCommandCopyWithImpl<$Res, TradeCommand>;
  @useResult
  $Res call({
    String id,
    String symbol,
    TradeType type,
    List<Command> commands,
    @BooleanConverter() bool isClosed,
    @DateTimeConverter() DateTime? closingDate,
    double roi,
    double pnl,
    double marginRatio,
    String note,
    double exitPrice,
    @BooleanConverter() bool isTest,
  });
}

/// @nodoc
class _$TradeCommandCopyWithImpl<$Res, $Val extends TradeCommand>
    implements $TradeCommandCopyWith<$Res> {
  _$TradeCommandCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TradeCommand
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? symbol = null,
    Object? type = null,
    Object? commands = null,
    Object? isClosed = null,
    Object? closingDate = freezed,
    Object? roi = null,
    Object? pnl = null,
    Object? marginRatio = null,
    Object? note = null,
    Object? exitPrice = null,
    Object? isTest = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            symbol: null == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TradeType,
            commands: null == commands
                ? _value.commands
                : commands // ignore: cast_nullable_to_non_nullable
                      as List<Command>,
            isClosed: null == isClosed
                ? _value.isClosed
                : isClosed // ignore: cast_nullable_to_non_nullable
                      as bool,
            closingDate: freezed == closingDate
                ? _value.closingDate
                : closingDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            roi: null == roi
                ? _value.roi
                : roi // ignore: cast_nullable_to_non_nullable
                      as double,
            pnl: null == pnl
                ? _value.pnl
                : pnl // ignore: cast_nullable_to_non_nullable
                      as double,
            marginRatio: null == marginRatio
                ? _value.marginRatio
                : marginRatio // ignore: cast_nullable_to_non_nullable
                      as double,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
            exitPrice: null == exitPrice
                ? _value.exitPrice
                : exitPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            isTest: null == isTest
                ? _value.isTest
                : isTest // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TradeCommandImplCopyWith<$Res>
    implements $TradeCommandCopyWith<$Res> {
  factory _$$TradeCommandImplCopyWith(
    _$TradeCommandImpl value,
    $Res Function(_$TradeCommandImpl) then,
  ) = __$$TradeCommandImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String symbol,
    TradeType type,
    List<Command> commands,
    @BooleanConverter() bool isClosed,
    @DateTimeConverter() DateTime? closingDate,
    double roi,
    double pnl,
    double marginRatio,
    String note,
    double exitPrice,
    @BooleanConverter() bool isTest,
  });
}

/// @nodoc
class __$$TradeCommandImplCopyWithImpl<$Res>
    extends _$TradeCommandCopyWithImpl<$Res, _$TradeCommandImpl>
    implements _$$TradeCommandImplCopyWith<$Res> {
  __$$TradeCommandImplCopyWithImpl(
    _$TradeCommandImpl _value,
    $Res Function(_$TradeCommandImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TradeCommand
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? symbol = null,
    Object? type = null,
    Object? commands = null,
    Object? isClosed = null,
    Object? closingDate = freezed,
    Object? roi = null,
    Object? pnl = null,
    Object? marginRatio = null,
    Object? note = null,
    Object? exitPrice = null,
    Object? isTest = null,
  }) {
    return _then(
      _$TradeCommandImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        symbol: null == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TradeType,
        commands: null == commands
            ? _value.commands
            : commands // ignore: cast_nullable_to_non_nullable
                  as List<Command>,
        isClosed: null == isClosed
            ? _value.isClosed
            : isClosed // ignore: cast_nullable_to_non_nullable
                  as bool,
        closingDate: freezed == closingDate
            ? _value.closingDate
            : closingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        roi: null == roi
            ? _value.roi
            : roi // ignore: cast_nullable_to_non_nullable
                  as double,
        pnl: null == pnl
            ? _value.pnl
            : pnl // ignore: cast_nullable_to_non_nullable
                  as double,
        marginRatio: null == marginRatio
            ? _value.marginRatio
            : marginRatio // ignore: cast_nullable_to_non_nullable
                  as double,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
        exitPrice: null == exitPrice
            ? _value.exitPrice
            : exitPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        isTest: null == isTest
            ? _value.isTest
            : isTest // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TradeCommandImpl extends _TradeCommand {
  _$TradeCommandImpl({
    required this.id,
    required this.symbol,
    required this.type,
    required this.commands,
    @BooleanConverter() this.isClosed = false,
    @DateTimeConverter() this.closingDate = null,
    this.roi = 0,
    this.pnl = 0,
    this.marginRatio = 0,
    this.note = '',
    this.exitPrice = 0,
    @BooleanConverter() this.isTest = false,
  }) : super._();

  factory _$TradeCommandImpl.fromJson(Map<String, dynamic> json) =>
      _$$TradeCommandImplFromJson(json);

  @override
  String id;
  @override
  String symbol;
  @override
  TradeType type;
  // required double leverage,
  // required double stopPrice,
  @override
  List<Command> commands;
  // required double size,
  // required double margin,
  // required double liqPrice,
  // required double entryPrice,
  @override
  @JsonKey()
  @BooleanConverter()
  bool isClosed;
  @override
  @JsonKey()
  @DateTimeConverter()
  DateTime? closingDate;
  // @Default(0) double stopPrice,
  //--------------------------------
  @override
  @JsonKey()
  double roi;
  @override
  @JsonKey()
  double pnl;
  @override
  @JsonKey()
  double marginRatio;
  @override
  @JsonKey()
  String note;
  @override
  @JsonKey()
  double exitPrice;
  @override
  @JsonKey()
  @BooleanConverter()
  bool isTest;

  @override
  String toString() {
    return 'TradeCommand(id: $id, symbol: $symbol, type: $type, commands: $commands, isClosed: $isClosed, closingDate: $closingDate, roi: $roi, pnl: $pnl, marginRatio: $marginRatio, note: $note, exitPrice: $exitPrice, isTest: $isTest)';
  }

  /// Create a copy of TradeCommand
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TradeCommandImplCopyWith<_$TradeCommandImpl> get copyWith =>
      __$$TradeCommandImplCopyWithImpl<_$TradeCommandImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TradeCommandImplToJson(this);
  }
}

abstract class _TradeCommand extends TradeCommand {
  factory _TradeCommand({
    required String id,
    required String symbol,
    required TradeType type,
    required List<Command> commands,
    @BooleanConverter() bool isClosed,
    @DateTimeConverter() DateTime? closingDate,
    double roi,
    double pnl,
    double marginRatio,
    String note,
    double exitPrice,
    @BooleanConverter() bool isTest,
  }) = _$TradeCommandImpl;
  _TradeCommand._() : super._();

  factory _TradeCommand.fromJson(Map<String, dynamic> json) =
      _$TradeCommandImpl.fromJson;

  @override
  String get id;
  set id(String value);
  @override
  String get symbol;
  set symbol(String value);
  @override
  TradeType get type;
  set type(TradeType value); // required double leverage,
  // required double stopPrice,
  @override
  List<Command> get commands; // required double leverage,
  // required double stopPrice,
  set commands(List<Command> value); // required double size,
  // required double margin,
  // required double liqPrice,
  // required double entryPrice,
  @override
  @BooleanConverter()
  bool get isClosed; // required double size,
  // required double margin,
  // required double liqPrice,
  // required double entryPrice,
  @BooleanConverter()
  set isClosed(bool value);
  @override
  @DateTimeConverter()
  DateTime? get closingDate;
  @DateTimeConverter()
  set closingDate(DateTime? value); // @Default(0) double stopPrice,
  //--------------------------------
  @override
  double get roi; // @Default(0) double stopPrice,
  //--------------------------------
  set roi(double value);
  @override
  double get pnl;
  set pnl(double value);
  @override
  double get marginRatio;
  set marginRatio(double value);
  @override
  String get note;
  set note(String value);
  @override
  double get exitPrice;
  set exitPrice(double value);
  @override
  @BooleanConverter()
  bool get isTest;
  @BooleanConverter()
  set isTest(bool value);

  /// Create a copy of TradeCommand
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TradeCommandImplCopyWith<_$TradeCommandImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
