import 'package:core/core.dart';
import 'package:get/get.dart';
import 'package:invest_cal/src/models/model/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/services/trade.service.dart';



class TradeController extends GetxController {
  final RxList<TradeCommand> _trades = <TradeCommand>[].obs;
  final RxList<TradeCommand> _tradesTest = <TradeCommand>[].obs;

  List<TradeCommand> get trades => _trades;
  List<TradeCommand> get tradesTest => _tradesTest;

  @override
  void onInit() {
    super.onInit();
    getTrades(isTest: false);
    getTrades(isTest: true);
  }

  Future<List<TradeCommand>> getTrades({bool isTest = false}) async {
    if (isTest) {
      final _res = await TradeService.getTradeCommandActive(isTest: isTest);
      _tradesTest.value = _res;
      return _res;
    } else {
      final _res = await TradeService.getTradeCommandActive(isTest: isTest);
      _trades.value = _res;
      return _res;
    }
  }

  Future<Map<String, TradeCommandByDate>> getPnlByDate({
    required DateTime fromDate,
    required DateTime toDate,
  }) async {
    final _res = await TradeService.getTradeCommands(
      fromDate: fromDate,
      toDate: toDate,
    );
    final pnl = <String, TradeCommandByDate>{};
    for (var trade in _res) {
      final date = trade.closingDate!.toLocal().format("dd/MM/yyyy");
      if (pnl.containsKey(date)) {
        pnl[date]!.pnl = pnl[date]!.pnl + trade.pnl;
        pnl[date]!.trades.add(trade);
      } else {
        pnl[date] = TradeCommandByDate(
          date: trade.closingDate!.toLocal(),
          trades: [trade],
          pnl: trade.pnl,
        );
      }
    }
    return pnl;
  }

  void deleteTrade(TradeCommand trade) {
    TradeService.delete(trade);
    if (trade.isTest) {
      _tradesTest.remove(trade);
    } else {
      _trades.remove(trade);
    }
  }

  void closeTrade(TradeCommand trade) {
    trade.isClosed = true;
    trade.roi = trade.pnl / trade.commands.where((e) => e.isActive).fold(0, (a, b) => a + b.margin) * 100;
    trade.syncToLocal();
    _trades.remove(trade);
  }

  void moveToTest(TradeCommand trade) {
    trade.isTest = true;
    trade.syncToLocal();
    _trades.remove(trade);
    _tradesTest.add(trade);
  }

  Future<double> pnlToDay() async {
    final res = await TradeService.getTradeCommands(
      fromDate: DateTime.now().startOfDay(),
      toDate: DateTime.now().endOfDay(),
    );
    final pnl = res.fold(0.0, (a, b) => a + b.pnl);
    return pnl;
  }
}
