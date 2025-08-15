import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invest_cal/src/constants/icons.dart';
import 'package:invest_cal/src/controllers/crypto.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_close_screen.dart';
import 'package:invest_cal/src/screens/main/home/dca_calculator.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';
import 'package:invest_cal/src/utils/number.dart';

var _redColor = Color(0xFFf6455d);
var _greenColor = Color(0xFF2cbe85);

double parseMoneyToDouble(String formattedText) {
  if (formattedText.isEmpty) return 0.0;
  // Giữ lại số và dấu chấm (nếu có thập phân)
  String numericString = formattedText.replaceAll(RegExp(r'[^0-9.]'), '');
  return double.tryParse(numericString) ?? 0.0;
}

class TradeItemWidget extends StatefulWidget {
  const TradeItemWidget({super.key, required this.trade, this.prefix = ""});
  final TradeCommand trade;
  final String prefix;

  @override
  State<TradeItemWidget> createState() => _TradeItemWidgetState();
}

class _TradeItemWidgetState extends State<TradeItemWidget> {
  final cryptoController = Get.find<CryptoController>();
  late TradeItemController tradeItemController;
  UpdatePriceEvent? priceEvent;
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = "${widget.prefix}${widget.trade.id}";

    tradeItemController = Get.put(
      TradeItemController(trade: widget.trade),
      permanent: false,
      tag: _tag,
    );

    tradeItemController.register();

    cryptoController.updatePrice(widget.trade.symbol, updatePrice);
  }

  void updatePrice(UpdatePriceEvent event) {
    setState(() {
      priceEvent = event;
    });
  }

  void changeType() {
    final trade = widget.trade;
    trade.type = trade.type == TradeType.buy ? TradeType.sell : TradeType.buy;
    trade.syncToLocal();
    tradeItemController.updateTrade(trade);
  }

  void moveToTest() {
    Get.find<TradeController>().moveToTest(widget.trade);
    // final trade = widget.trade;
    // trade.isTest = true;
    // trade.syncToLocal();
    // tradeItemController.updateTrade(trade);
  }

  @override
  void dispose() {
    print("dispose");
    super.dispose();
    // tradeItemController.delete();
    cryptoController.removeUpdatePrice(widget.trade.symbol, updatePrice);
    Get.delete<TradeItemController>(tag: _tag);
  }

  void _delete({isClosePopup = false}) {
    Cupertino.showAlertDialog(
      context: context,
      title: Text("Delete Trade"),
      content: Text("Are you sure you want to delete this trade?"),
      actions: [
        CupertinoDialogAction(
          child: Text("Cancel"),
          onPressed: () {
            Get.back();
          },
        ),
        CupertinoDialogAction(
          child: Text("Delete"),
          isDestructiveAction: true,
          onPressed: () {
            Get.find<TradeController>().deleteTrade(widget.trade);
            if (isClosePopup) {
              Get.back();
            }
            Get.back();
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final trade = widget.trade;
    final commands = trade.commands;

    final command = commands.lastWhere(
      (e) => e.isActive,
      orElse: () => commands.first,
    );

    // final firstCommand = trade.commands.first;
    return Container(
      padding: EdgeInsets.only(bottom: Spacing.medium, top: Spacing.small),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: onSurface.withAlpha(50), width: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: Spacing.medium,
              right: Spacing.small,
            ),
            child: Row(
              spacing: Spacing.xSmall,
              children: [
                if (trade.type == TradeType.sell) SellIcon() else BuyIcon(),
                Text(
                  trade.symbol,
                  style: TextStyle(
                    // fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // Container(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: Spacing.xSmall,
                //     vertical: Spacing.xSmall / 2,
                //   ),
                //   decoration: BoxDecoration(
                //     color: onSurface.withAlpha(30),
                //     borderRadius: BorderRadius.circular(Spacing.xSmall),
                //   ),
                //   child: Text("Vĩnh cửu", style: TextStyle(fontSize: 11)),
                // ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Spacing.xSmall,
                    vertical: Spacing.xSmall / 2,
                  ),
                  decoration: BoxDecoration(
                    color: onSurface.withAlpha(30),
                    borderRadius: BorderRadius.circular(Spacing.xSmall),
                  ),
                  child: Text(
                    "Cross ${command.leverage.toInt()}X",
                    style: TextStyle(fontSize: 11),
                  ),
                ),
                Spacer(),
                // Container(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: Spacing.xSmall,
                //     vertical: Spacing.xSmall / 2,
                //   ),
                //   decoration: BoxDecoration(
                //     color: onSurface.withAlpha(30),
                //     borderRadius: BorderRadius.circular(Spacing.xSmall),
                //   ),
                //   child: Text(
                //     "DEMO",
                //     style: TextStyle(fontSize: 11),
                //   ),
                // ),
                SIconButton(
                  child: Icon(
                    CupertinoIcons.ellipsis_vertical,
                    size: 18,
                    color: onSurface.withAlpha(100),
                  ),
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    Modal.showBottomSheet(
                      context: context,
                      builder: (context, scrollController) {
                        return Column(
                          children: [
                            ActionSheet(
                              title: Text(
                                trade.type == TradeType.buy
                                    ? "Change to short"
                                    : "Change to long",
                              ),
                              icon: trade.type == TradeType.buy
                                  ? SellIcon()
                                  : BuyIcon(),
                              onTap: () {
                                changeType();
                                Navigator.pop(context);
                              },
                            ),
                            if (!trade.isTest)
                              ActionSheet(
                                title: Text("Move to Test Trade"),
                                icon: SvgPicture.asset(
                                  MyIcons.arrowUturnRight,
                                  colorFilter: ColorFilter.mode(
                                    onSurface,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                onTap: () {
                                  moveToTest();
                                  Navigator.pop(context);
                                },
                              ),
                            ActionSheet(
                              color: Colors.red,
                              title: Text("Delete"),
                              icon: Icon(Icons.delete),
                              onTap: () {
                                _delete(isClosePopup: true);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.small,
            ),
            child: Column(
              spacing: Spacing.small,
              children: [
                Obx(() {
                  final pnl = tradeItemController.pnl;
                  final roi = tradeItemController.roi;
                  return Row(
                    spacing: Spacing.small,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TradeField(
                        label: "PNL (USDT)",
                        valueText: formatMoney(tradeItemController.pnl).text,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: pnl == 0
                              ? null
                              : pnl > 0
                              ? _greenColor
                              : _redColor,
                        ),
                      ),
                      TradeField(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        label: "ROI",
                        valueText: "${formatMoney(roi).text}%",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: pnl == 0
                              ? null
                              : pnl > 0
                              ? _greenColor
                              : _redColor,
                        ),
                      ),
                    ],
                  );
                }),
                Obx(() {
                  final margin = tradeItemController.margin;
                  final size = tradeItemController.size;
                  final command = tradeItemController.command;
                  final liqPrice = tradeItemController.liqPrice;
                  return Row(
                    spacing: Spacing.medium,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: Spacing.small,
                        children: [
                          TradeField(
                            label: "Size (USDT)",
                            valueText: formatMoney(size).text,
                          ),
                          TradeField(
                            label: "Entry Price (USDT)",
                            valueText: formatMoney(command.priceAvg).text,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: Spacing.small,
                        children: [
                          TradeField(
                            label: "Margin (USDT)",
                            valueText: formatMoney(margin).text,
                          ),
                          TradeField(
                            label: "Mark Price (USDT)",
                            valueText: priceEvent?.priceText,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: Spacing.small,
                          children: [
                            Opacity(
                              opacity: 0,
                              child: TradeField(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                label: "Risk ratio",
                                isUnderline: true,
                                valueText: "20%",
                                style: TextStyle(
                                  color: _greenColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            TradeField(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              label: "Liq.Price (USDT)",
                              valueText: liqPrice < 0
                                  ? "--"
                                  : formatMoney(liqPrice).text,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),

          // Padding(
          //   padding: EdgeInsets.only(
          //     left: Spacing.medium,
          //     right: Spacing.medium,
          //     top: Spacing.xSmall,
          //     bottom: Spacing.small,
          //   ),
          //   child: Row(
          //     spacing: Spacing.small,
          //     children: [
          //       Text(
          //         "Commission≈",
          //         style: TextStyle(
          //           fontSize: 12,
          //           color: onSurface.withAlpha(100),
          //         ),
          //       ),
          //       Text("0,1%"),
          //       // Icon(Icons.edit, size: 16),
          //       Spacer(),
          //       Text(
          //         "Fee (USDT)≈",
          //         style: TextStyle(
          //           fontSize: 12,
          //           color: onSurface.withAlpha(100),
          //         ),
          //       ),
          //       Text(
          //         "-5.00 USDT",
          //         style: TextStyle(
          //           fontSize: 14,
          //           color: _redColor,
          //           fontWeight: FontWeight.bold,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          if (command.takeProfit > 0)
            Padding(
              padding: EdgeInsets.only(
                left: Spacing.medium,
                right: Spacing.medium,
                top: Spacing.xSmall,
                bottom: Spacing.small,
              ),
              child: Row(
                spacing: Spacing.small,
                children: [
                  Text(
                    "TP/SL",
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                  Text("${formatMoney(command.takeProfit).text} / ___"),
                  // Icon(Icons.edit, size: 16),
                  Spacer(),
                  Text(
                    "PNL (USDT)",
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                  Text(
                    "${formatMoney(command.pnl).text}",
                    style: TextStyle(
                      fontSize: 14,
                      color: _greenColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          if (trade.note.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Spacing.medium,
                vertical: Spacing.small,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xSmall,
                children: [
                  Text(
                    "Note",
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                  Text(trade.note),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
            child: Row(
              spacing: Spacing.small,
              children: [
                Obx(() {
                  final commands = tradeItemController.trade.commands;
                  return Expanded(
                    child: SButton(
                      color: ButtonColor.grey,
                      child: Text(
                        "DCA Cal${commands.length > 1 ? " (${commands.length - 1})" : ""}",
                        style: TextStyle(fontSize: 12),
                      ),
                      onTap: () async {
                        FocusScope.of(context).unfocus();

                        final result = await Get.to(
                          () => DCAScreen(id: trade.id),
                          gestureWidth: (context) =>
                              MediaQuery.of(context).size.width * 0.8,
                        );

                        // print("result: $result");

                        // if (result == 'save') {

                        // }

                        // Get.to(() => DCAScreen(trade: trade));
                        // Get.find<SystemController>()
                        //     .getNavigator('home')
                        //     .currentState
                        //     ?.push(
                        //       MaterialPageRoute(
                        //         builder: (context) => DCAScreen(),
                        //       ),
                        //     );
                      },
                    ),
                  );
                }),
                if (!trade.isTest)
                  Expanded(
                    child: SButton(
                      color: ButtonColor.grey,
                      child: Text("Note", style: TextStyle(fontSize: 12)),
                      onTap: () {
                        Modal.showBottomSheet(
                          context: context,
                          size: 0.6,
                          maxSize: 0.8,
                          draggableScrollable: true,
                          builder: (context, scrollController) {
                            return TradeItemCloseScreen(
                              trade: trade,
                              scrollController: scrollController,
                            );
                          },
                        );
                      },
                    ),
                  ),
                if (!trade.isTest)
                  Expanded(
                    child: SButton(
                      color: ButtonColor.grey,
                      child: Text("Close", style: TextStyle(fontSize: 12)),
                      onTap: () {
                        Modal.showBottomSheet(
                          context: context,
                          size: 0.6,
                          maxSize: 0.8,
                          draggableScrollable: true,
                          builder: (context, scrollController) {
                            return TradeItemCloseScreen(
                              isClose: true,
                              trade: trade,
                              scrollController: scrollController,
                            );
                          },
                        );
                      },
                    ),
                  ),
                if (trade.isTest)
                  Expanded(
                    child: SButton(
                      color: ButtonColor.grey,
                      child: Text("Delete", style: TextStyle(fontSize: 12)),
                      onTap: _delete,
                    ),
                  ),
                // Expanded(
                //   child: SButton(
                //     color: ButtonColor.grey,
                //     child: Text(
                //       "Chat with AI",
                //       style: TextStyle(fontSize: 12),
                //     ),
                //   ),
                // ),
                // Expanded(
                //   child: SButton(
                //     color: ButtonColor.grey,
                //     child: Text("Close", style: TextStyle(fontSize: 12)),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TradeField extends StatelessWidget {
  const TradeField({
    super.key,
    this.label,
    this.labelWidget,
    this.isUnderline = false,
    this.valueText,
    this.value,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.style,
    this.isColumn = true,
  });

  final String? label;
  final Widget? labelWidget;
  final bool isUnderline;
  final String? valueText;
  final Widget? value;
  final CrossAxisAlignment crossAxisAlignment;
  final TextStyle? style;
  final bool isColumn;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final children = [
      Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isUnderline
                  ? onSurface.withAlpha(100)
                  : Colors.transparent,
              width: 0.5,
            ),
          ),
        ),
        child:
            labelWidget ??
            Text(
              label ?? "",
              style: TextStyle(fontSize: 12, color: onSurface.withAlpha(100)),
            ),
      ),
      if (value != null)
        value!
      else if (valueText != null)
        Text(
          valueText!,
          style: TextStyle(fontSize: 14, color: onSurface).copyWith(
            fontWeight: style?.fontWeight,
            fontSize: style?.fontSize,
            color: style?.color,
          ),
        ),
    ];

    if (isColumn) {
      return Column(
        crossAxisAlignment: crossAxisAlignment,
        spacing: Spacing.xSmall,
        children: children,
      );
    }

    return Row(spacing: Spacing.xSmall, children: children);
  }
}

class SellIcon extends StatelessWidget {
  const SellIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _redColor,
        borderRadius: BorderRadius.circular(Spacing.xSmall),
      ),
      child: Text(
        "S",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

class BuyIcon extends StatelessWidget {
  const BuyIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _greenColor,
        borderRadius: BorderRadius.circular(Spacing.xSmall),
      ),
      child: Text(
        "B",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

var _defaultTrade = TradeCommand(
  id: "",
  type: TradeType.buy,
  // leverage: 0,
  commands: [],
  symbol: "",
  // size: 0,
  // margin: 0,
  // liqPrice: 0,
  // entryPrice: 0,
);

class TradeItemController extends GetxController {
  late Rx<TradeCommand> _trade = Rx<TradeCommand>(_defaultTrade);
  final cryptoController = Get.find<CryptoController>();
  final accountController = Get.find<AccountController>();
  final RxDouble _liqPrice = 0.0.obs;
  final RxDouble _margin = 0.0.obs;
  final RxDouble _size = 0.0.obs;
  int _count = 0;

  void register() {
    _count++;
    print("register: $_count");
  }

  // void delete() {
  //   _count--;
  //   print("delete: $_count");

  //   if (_count == 0) {
  //     Get.delete<TradeItemController>(tag: trade.id);
  //   }
  // }

  late Rx<Command> _command;
  TradeItemController({required TradeCommand trade}) {
    _trade.value = trade;
    init();
  }
  @override
  void onInit() {
    super.onInit();
    cryptoController.updatePrice(trade.symbol, updateLiqPrice);
    // init();
  }

  final RxDouble _pnl = 0.0.obs;
  final RxDouble _roi = 0.0.obs;

  double get pnl => _pnl.value;
  double get roi => _roi.value;
  TradeCommand get trade => _trade.value;
  double get liqPrice => _liqPrice.value;
  double get margin => _margin.value;
  double get size => _size.value;
  Command get command => _command.value;

  set pnl(double value) {
    _pnl.value = value;
  }

  set roi(double value) {
    _roi.value = value;
  }

  set trade(TradeCommand value) {
    _trade.value = value;
  }

  void init() {
    var totalMargin = 0.0;
    var totalSize = 0.0;

    for (var i = 0; i < trade.commands.length; i++) {
      final command = trade.commands[i];
      if (!command.isActive && i > 0) {
        continue;
      }

      _command = command.obs;
      totalMargin += command.margin;
      totalSize += command.size;
    }

    _margin.value = totalMargin;
    _size.value = totalSize;

    // _command = trade.commands.lastWhere(
    //   (e) => e.isActive,
    //   orElse: () => trade.commands.first,
    // );

    if (trade.type == TradeType.buy) {
      _liqPrice.value = command.priceAvg * (1 - 361.92 / _size.value);
    } else {
      _liqPrice.value = command.priceAvg * (1 + 361.92 / _size.value);
    }
  }

  void updateLiqPrice(UpdatePriceEvent event) {
    // trade.liqPrice = currentPrice;
    if (trade.type == TradeType.buy) {
      pnl = (event.price - command.priceAvg) * (size / command.priceAvg) * 0.99;
      roi = (pnl / margin) * 100;
    } else {
      pnl = (command.priceAvg - event.price) * (size / command.priceAvg) * 0.99;
      roi = (pnl / margin) * 100;
    }

    if (!trade.isTest) {
      accountController.pnlByTrade[trade.id] = pnl;
    }
    // print("pnl: $pnl");
  }

  @override
  void onClose() {
    super.onClose();
    cryptoController.removeUpdatePrice(trade.symbol, updateLiqPrice);
  }

  void updateTrade(TradeCommand trade) {
    this.trade = trade;
    init();
  }
}
