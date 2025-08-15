import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';

class TradeList extends StatefulWidget {
  const TradeList({super.key});

  @override
  State<TradeList> createState() => _TradeListState();
}

class _TradeListState extends State<TradeList> {
  // List<TradeCommand>? trades;
  final TradeController tradeController = Get.find<TradeController>();
  bool isTest = false;

  @override
  void initState() {
    super.initState();
    fetchTrades();
  }

  void fetchTrades() async {
    await tradeController.getTrades(isTest: isTest);
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      children: [
        TradeListTab(
          onTabChanged: (index) {
            setState(() {
              isTest = index == 1;
            });
          },
        ),
        SizedBox(height: Spacing.large),
        Obx(() {
          List<TradeCommand> trades = [];

          if (isTest) {
            trades = tradeController.tradesTest;
          } else {
            trades = tradeController.trades;
          }

          if (trades.isEmpty) {
            return Container(
              padding: EdgeInsets.only(
                top: Spacing.large,
                bottom: Spacing.large * 2,
              ),
              child: Text(
                "No trades",
                style: TextStyle(fontSize: 14, color: onSurface.withAlpha(100)),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: trades.length,
            itemBuilder: (context, index) {
              return TradeItemWidget(
                key: ValueKey(trades[index].id),
                trade: trades[index],
              );
            },
          );
        }),
      ],
    );
  }
}

class TradeListTab extends StatefulWidget {
  const TradeListTab({super.key, required this.onTabChanged});
  final Function(int) onTabChanged;

  @override
  State<TradeListTab> createState() => _TradeListTabState();
}

class _TradeListTabState extends State<TradeListTab>
    with TickerProviderStateMixin {
  late TabController controller;
  final TradeController tradeController = Get.find<TradeController>();

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: onSurface.withAlpha(30))),
      ),
      child: Obx(() {
        final len = tradeController.trades.length;
        final lenTest = tradeController.tradesTest.length;
        return TabBar(
          controller: controller,
          isScrollable: false,
          tabAlignment: TabAlignment.center,
          dividerColor: Colors.transparent,
          indicatorColor: Color(0xFF4EA771),
          unselectedLabelColor: onSurface.withAlpha(100),
          labelColor: onSurface,
          labelPadding: EdgeInsets.symmetric(horizontal: Spacing.small),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          labelStyle: TextStyle(fontSize: 14),
          // padding: tabBarOption?.padding,
          padding: EdgeInsets.symmetric(horizontal: Spacing.small),
          indicatorPadding: EdgeInsets.only(bottom: 0),
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(color: Colors.yellow, width: 3),
            insets: EdgeInsets.symmetric(horizontal: 20),
          ),
          onTap: widget.onTabChanged,
          tabs: [
            Tab(
              child: Text(
                "Positions${len > 0 ? " ($len)" : ""}",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            Tab(
              child: Text(
                "Test Trades${lenTest > 0 ? " ($lenTest)" : ""}",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            // Container(
            //   // padding: tabBarOption?.labelPadding,
            //   child: Text(
            //     "Positions",
            //     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            //   ),
            // ),
            // Container(
            //   // padding: tabBarOption?.labelPadding,
            //   child: Text(
            //     "Test Trades",
            //     softWrap: false,
            //     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            //   ),
            // ),
          ],
        );
      }),
    );
  }
}
