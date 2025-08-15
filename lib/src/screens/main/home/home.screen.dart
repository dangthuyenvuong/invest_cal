import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/controllers/app.controller.dart';
import 'package:invest_cal/src/controllers/storage.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/extensions/number.dart';
import 'package:invest_cal/src/models/model/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/crypto_price_realtime.dart';
import 'package:invest_cal/src/screens/main/feature/trade_list.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';
import 'package:invest_cal/src/screens/main/home/_widget/edit_balance.dart';
import 'package:invest_cal/src/screens/main/home/compound_interest_screen.dart';
import 'package:invest_cal/src/screens/main/home/day_detail_screen.dart';
import 'package:invest_cal/src/services/trade.service.dart';
import 'package:visibility_detector/visibility_detector.dart';

final greenColor = Colors.green.shade600;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  final tradeController = Get.find<TradeController>();
  final scrollController = ScrollController();
  Map<String, TradeCommandByDate> pnlByDate = {};
  DateTime fetchDate = DateTime.now();
  final accountController = Get.find<AccountController>();
  double _pnl = 0;
  double _pnlToDay = 0;
  double _roiToDay = 0;

  late Timer _timer;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    calculatePnl();
    calculatePnlToDay();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      calculatePnl();
    });
    // calculatePnl();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void fetchCommands({
    required DateTime fromDate,
    required DateTime toDate,
  }) async {
    pnlByDate = {};
    setState(() {});
    pnlByDate = await tradeController.getPnlByDate(
      fromDate: fromDate,
      toDate: toDate,
    );
    setState(() {});
  }

  void calculatePnl() {
    final list = accountController.pnlByTrade.values;
    if (list.isEmpty) return;
    _pnl = accountController.pnlByTrade.values.reduce((a, b) => a + b);
    setState(() {});
  }

  void calculatePnlToDay() async {
    _pnlToDay = await tradeController.pnlToDay();
    _roiToDay = _pnlToDay / accountController.balance * 100;
    // _roiToDay = _pnlToDay / _pnl;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // cần gọi để keep alive
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return VisibilityDetector(
      key: ValueKey("home_screen"),
      onVisibilityChanged: (visibility) {
        if (visibility.visibleFraction > 0.5 && fetchDate != DateTime.now()) {
          fetchCommands(
            fromDate: fetchDate.startOfMonth(),
            toDate: fetchDate.endOfMonth(),
          );
          if (!_timer.isActive) {
            _timer.reactive();
          }
        }
      },
      child: Scaffold(
        // appBar: SAppBar(
        //   leading: Row(
        //     children: [
        //       SIconButton(
        //         child: Icon(
        //           Icons.menu,
        //           size: 20,
        //           color: onSurface.withAlpha(200),
        //         ),
        //         onTap: () {
        //           print("menu");
        //         },
        //       ),
        //       SizedBox(width: Spacing.small),
        //       CupertinoButton(
        //         padding: EdgeInsets.all(0),
        //         minimumSize: Size(0, 0),
        //         child: SAvatar(url: 'https://i.pravatar.cc/300', size: 30),
        //         onPressed: () {
        //           print("avatar");
        //         },
        //       ),
        //     ],
        //   ),
        //   // title: Text("Invest Cal"),
        //   actions: [
        //     // SIconButton(
        //     //   child: Icon(Icons.add),
        //     //   onTap: () {
        //     //     print(
        //     //       Get.find<SystemController>().getNavigator('home').currentState,
        //     //     );
        //     //     // Get.to(() => const DCAScreen());
        //     //     Get.find<SystemController>()
        //     //         .getNavigator('home')
        //     //         .currentState
        //     //         ?.push(
        //     //           CupertinoPageRoute(builder: (context) => const DCAScreen()),
        //     //         );
        //     //   },
        //     // ),
        //     Badge(
        //       label: Text('9+'),
        //       isLabelVisible: true,
        //       offset: Offset(0, 0),
        //       child: SIconButton(
        //         child: Icon(
        //           CupertinoIcons.bell_fill,
        //           size: 20,
        //           color: onSurface.withAlpha(200),
        //         ),
        //         onTap: () {
        //           print("settings");
        //         },
        //       ),
        //     ),
        //     Badge(
        //       label: Text('9+'),
        //       isLabelVisible: true,
        //       offset: Offset(0, 0),
        //       child: SIconButton(
        //         child: Icon(
        //           CupertinoIcons.chat_bubble_text,
        //           size: 20,
        //           color: onSurface.withAlpha(200),
        //         ),
        //         onTap: () {
        //           print("settings");
        //         },
        //       ),
        //     ),
        //   ],
        // ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: Spacing.large),
                // physics: ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: Spacing.medium,
                        right: Spacing.medium,
                      ),
                      child: Obx(() {
                        final isShowBalance =
                            Get.find<AppController>().isShowBalance;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: Spacing.small,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Total Estimated Value (USDT)",
                                  style: TextStyle(
                                    fontSize: 12,
                                    // color: onSurface.withAlpha(100),
                                  ),
                                ),
                                SIconButton(
                                  onTap: () {
                                    HapticFeedback.mediumImpact();
                                    Get.find<AppController>().isShowBalance =
                                        !isShowBalance;
                                  },
                                  child: Icon(
                                    CupertinoIcons.eye_fill,
                                    size: 12,
                                    color: onSurface.withAlpha(100),
                                  ),
                                ),
                              ],
                            ),
                            Obx(() {
                              final balance = accountController.balance + _pnl;
                              return Text(
                                isShowBalance
                                    ? "${balance.toStringAsFixed(2)} \$"
                                    : "******** \$",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            }),

                            Row(
                              spacing: Spacing.xSmall,
                              children: [
                                Container(
                                  child: Text(
                                    "Today’s PnL",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: onSurface.withAlpha(100),
                                    ),
                                  ),
                                ),
                                Text(
                                  isShowBalance
                                      ? "${_pnlToDay > 0 ? "+" : ""}${_pnlToDay.toStringAsFixed(2)} \$ (${_roiToDay > 0 ? "+" : ""}${_roiToDay.toStringAsFixed(2)}%)"
                                      : "********",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: _pnlToDay == 0
                                        ? onSurface
                                        : _pnlToDay > 0
                                        ? Constants.green
                                        : Constants.red,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: Spacing.small),
                            Row(
                              spacing: Spacing.small,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Cupertino.showModalPopup(
                                        context: context,

                                        builder: (context) => Center(
                                          child: Material(
                                            color: Colors.transparent,
                                            child: Center(
                                              child: EditBalance(balance: 0),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Obx(() {
                                      return TradeField(
                                        labelWidget: Row(
                                          spacing: Spacing.xSmall,
                                          children: [
                                            Text(
                                              "Wallet Balance (USDT)",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: onSurface.withAlpha(100),
                                              ),
                                            ),
                                            Icon(
                                              CupertinoIcons.square_pencil,
                                              size: 12,
                                              color: onSurface.withAlpha(150),
                                            ),
                                          ],
                                        ),
                                        valueText: isShowBalance
                                            ? "${accountController.balance.toStringAsFixed(2)} \$"
                                            : "******** \$",
                                      );
                                    }),
                                  ),
                                ),
                                Expanded(
                                  child: TradeField(
                                    label: "Unrealized PnL (USDT)",
                                    valueText: isShowBalance
                                        ? "${_pnl > 0 ? "+" : ""}${_pnl.toStringAsFixed(2)} \$"
                                        : "******** \$",
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }),
                    ),
                    SizedBox(height: Spacing.small),
                    Padding(
                      padding: EdgeInsets.only(
                        left: Spacing.medium,
                        right: Spacing.medium,
                      ),
                      child: SCalendar(
                        isShowFull: true,
                        backgroundColor: Colors.transparent,
                        padding: EdgeInsets.zero,
                        onChangeMonth: (date) {
                          fetchDate = date;
                          fetchCommands(
                            fromDate: date.startOfMonth(),
                            toDate: date.endOfMonth(),
                          );
                        },
                        itemBuilder: (date) {
                          final totalAmount =
                              pnlByDate[date.toLocal().format("dd/MM/yyyy")]
                                  ?.pnl;
                          final color = totalAmount.equal([null, 0])
                              ? onSurface.withAlpha(100)
                              : totalAmount! > 0
                              ? Constants.green
                              : Constants.red;

                          return GestureDetector(
                            onTap: () {
                              if (totalAmount == null) return;
                              Get.to(
                                () => DayDetailScreen(
                                  tradeCommandByDate:
                                      pnlByDate[date.toLocal().format(
                                        "dd/MM/yyyy",
                                      )]!,
                                ),
                                gestureWidth: (context) =>
                                    MediaQuery.of(context).size.width * 0.8,
                                id: 1,
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: color.withAlpha(10),
                                  borderRadius: BorderRadius.circular(
                                    Spacing.small,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: Spacing.xSmall,
                                  children: [
                                    Text(
                                      date.day.toString(),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: onSurface,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (totalAmount != null)
                                      Text(
                                        "${totalAmount == 0
                                            ? ""
                                            : totalAmount > 0
                                            ? "+"
                                            : ""}${totalAmount.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: color,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: Spacing.small),
                    GestureDetector(
                      onTap: () {
                        // Navigator.of(context).push(
                        //   context,
                        //   CupertinoPageRoute(
                        //     builder: (context) => CompoundInterestScreen(),

                        //   ),

                        // );

                        Get.to(
                          () => CompoundInterestScreen(),
                          gestureWidth: (context) =>
                              MediaQuery.of(context).size.width * 0.8,
                          id: 1,
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: Spacing.medium,
                          right: Spacing.medium,
                        ),
                        child: Text(
                          "View Compound Interest Table",
                          style: TextStyle(
                            fontSize: 12,
                            color: onSurface.withAlpha(100),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Spacing.medium),
                    // Text(
                    //   "Pending Exit Trades",
                    //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    // ),
                    // SizedBox(height: Spacing.medium),
                    Obx(() {
                      final favorite = Get.find<StorageController>()
                          .symbolFavorite
                          .keys
                          .toList();
                      final _width =
                          MediaQuery.of(context).size.width / 3 -
                          Spacing.small * 2;
                      return Padding(
                        padding: EdgeInsets.only(
                          left: Spacing.small,
                          right: Spacing.small,
                        ),
                        child: Wrap(
                          spacing: Spacing.medium,
                          runSpacing: Spacing.medium,
                          children: List.generate(favorite.length, (index) {
                            return Container(
                              width: _width,
                              child: CryptoPriceRealtime(
                                symbol: favorite[index],
                                // isSelected: _symbol == favorite[index],
                                // onTap: onSelectSymbol,
                              ),
                            );
                          }),
                        ),
                      );
                    }),
                    TradeList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AccountController extends GetxController {
  final pnl = 0.0.obs;
  final roi = 0.0.obs;
  final _balance = 0.0.obs;
  Map<String, double> pnlByTrade = {};

  double get balance => _balance.value;
  set balance(double value) => _balance.value = value;

  @override
  void onInit() {
    super.onInit();
    StorageService.controller(key: "balance", value: _balance);
  }
}
