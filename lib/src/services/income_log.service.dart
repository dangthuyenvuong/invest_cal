import 'package:core/core.dart';
import 'package:invest_cal/src/models/income_log/model.dart';

class IncomeLogService {
  // static Future<void> addIncomeLog(IncomeLog incomeLog) async {
  //   await IncomeLogTable.create(incomeLog);
  // }

  // static Future<List<IncomeLog>> getReport({
  //   required DateTime startDate,
  //   required DateTime endDate,
  // }) async {
  //   final incomeLogs = await IncomeLogTable.find(
  //     where: [
  //       Where(
  //         column: 'date',
  //         value: startDate.toIso8601String(),
  //         operator: WhereOperator.GREATER_THAN_OR_EQUAL,
  //       ),
  //       Where(
  //         column: 'date',
  //         value: endDate.toIso8601String(),
  //         operator: WhereOperator.LESS_THAN_OR_EQUAL,
  //       ),
  //     ],
  //   );
  //   return incomeLogs;
  // }
}
