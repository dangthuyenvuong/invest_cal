import 'package:core/core.dart';
import 'package:invest_cal/src/models/trade/model.dart';

class TradeService {
  static Future<List<TradeCommand>> getTradeCommands({
    required DateTime fromDate,
    required DateTime toDate,
  }) async {
    final commands = await TradeCommandTable.find(
      where: [
        Where(
          column: 'closingDate',
          value: fromDate.toIso8601String(),
          operator: WhereOperator.GREATER_THAN_OR_EQUAL,
        ),
        Where(
          column: 'closingDate',
          value: toDate.toIso8601String(),
          operator: WhereOperator.LESS_THAN_OR_EQUAL,
        ),
      ],
    );
    return commands;
  }

  static Future<TradeCommand?> get(String id) async {
    final trade = await TradeCommandTable.findById(id);
    return trade;
  }

  static Future<void> create(TradeCommand tradeCommand) async {
    await TradeCommandTable.create(tradeCommand);
  }

  static Future<List<TradeCommand>> getTradeCommandActive({
    bool isTest = false,
  }) async {
    final commands = await TradeCommandTable.find(
      where: [
        Where(column: 'isClosed', value: false),
        Where(column: 'isTest', value: isTest),
      ],
    );
    return commands;
  }

  static Future<void> update(TradeCommand tradeCommand) async {
    await TradeCommandTable.update(tradeCommand);
  }

  static Future<void> delete(TradeCommand tradeCommand) async {
    await TradeCommandTable.deleteById(tradeCommand.id);
  }
}
