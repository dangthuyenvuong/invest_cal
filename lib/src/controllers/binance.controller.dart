import 'package:core/core.dart';
import 'package:invest_cal/src/models/binance/model.dart';
import 'package:invest_cal/src/services/binance.service.dart';

class BinanceController extends GetxController {
  final _exhangeInfo = <ExhangeInfo>[].obs;

  List<ExhangeInfo> get exhangeInfo => _exhangeInfo;

  @override
  void onInit() {
    super.onInit();

    _init();
  }

  void _init() async {
    _exhangeInfo.value = await BinanceService.getExhangeInfo('BTCUSDT');
  }
}
