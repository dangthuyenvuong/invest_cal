import 'package:core/core.dart';
import 'package:core/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/model/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';
import 'package:invest_cal/src/screens/_widget/trade_log_widget.dart';
import 'package:invest_cal/src/services/trade.service.dart';
import 'package:invest_cal/src/utils/number.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';

class DayDetailScreen extends StatefulWidget {
  const DayDetailScreen({super.key, required this.tradeCommandByDate});
  final TradeCommandByDate tradeCommandByDate;

  @override
  State<DayDetailScreen> createState() => _DayDetailScreenState();
}

class _DayDetailScreenState extends State<DayDetailScreen> {
  final tradeController = Get.find<TradeController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pnl = widget.tradeCommandByDate.pnl;
    final date = widget.tradeCommandByDate.date;
    final trades = widget.tradeCommandByDate.trades;
    return Scaffold(
      appBar: SAppBar(
        padding: EdgeInsets.only(right: Spacing.medium),
        leading: IconBack(),
        title: Text(date.format("dd/MM/yyyy")),
        // actions: [
        //   Text(
        //     "${pnl > 0 ? "+" : ""} ${formatMoney(pnl).text}",
        //     style: TextStyle(
        //       fontWeight: FontWeight.bold,
        //       color: pnl > 0 ? Constants.green : Constants.red,
        //     ),
        //   ),
        // ],
      ),
      body: CustomScrollView(
        // physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Row(children: []),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: trades.length,
                  itemBuilder: (context, index) {
                    return TradeLogWidget(trade: trades[index]);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
