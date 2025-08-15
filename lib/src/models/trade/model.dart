import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invest_cal/table_builder/table_schema.dart';

part 'model.freezed.dart';
part 'model.g.dart';
part 'model.table.dart';

enum TradeType { buy, sell }

enum CommandStatus {
  created,
  scheduled,
  executed,
}

@unfreezed
class Command with _$Command {
  factory Command({
    required String id,
    required double size,
    required double margin,
    required double entryPrice,
    required double leverage,

    @Default(CommandStatus.created) CommandStatus status,
    @Default(false) bool isActive,
    @Default(true) bool enabled,
    @Default(false) bool isLocked,
    @Default(0.0) double cryptoAmount,
    @Default(0.0) double priceAvg,
    @Default(0.0) double takeProfit,
    @Default(0.0) double pnl,
    @Default(0.0) double liqPrice,
    @Default(true) bool isExpanded,

    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(null)
    Function()? listener,
  }) = _Command;

  factory Command.fromJson(Map<String, dynamic> json) =>
      _$CommandFromJson(json);
}

@unfreezed
@TableSchema(
  // table: 'tasks',
  // search: ['name'],
  // primaryKey: 'id',
  // unique: [],
)
class TradeCommand with _$TradeCommand {
  factory TradeCommand({
    required String id,
    required String symbol,
    required TradeType type,
    // required double leverage,
    // required double stopPrice,
    required List<Command> commands,
    // required double size,
    // required double margin,
    // required double liqPrice,
    // required double entryPrice,

    @BooleanConverter() @Default(false) bool isClosed,
    @DateTimeConverter() @Default(null) DateTime? closingDate,
    // @Default(0) double stopPrice,

    //--------------------------------
    @Default(0) double roi,
    @Default(0) double pnl,
    @Default(0) double marginRatio,
    @Default('') String note,
    @Default(0) double exitPrice,
    @BooleanConverter() @Default(false) bool isTest,
    // @Default(false) bool isDemo,
  }) = _TradeCommand;

  factory TradeCommand.fromJson(Map<String, dynamic> json) =>
      _$TradeCommandFromJson(json);

  const TradeCommand._();

  // double get roi {
  //   final pnl = this.pnl;
  //   final margin = commands.where((e) => e.isActive).first.margin;
  //   return pnl / margin * 100;
  // }
}
