import 'package:core/core.dart';
import 'package:invest_cal/src/models/binance/model.dart';

class BinanceService {
  static Future<List<ExhangeInfo>> getExhangeInfo(String symbol) async {
    final response = await Http.get(
      'https://fapi.binance.com/fapi/v1/exchangeInfo',
    );

    return response['symbols']
        .map<ExhangeInfo>((e) => ExhangeInfo.fromJson(e))
        .toList();
  }
}
