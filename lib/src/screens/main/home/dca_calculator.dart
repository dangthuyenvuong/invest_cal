import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/extensions/number.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/main/home/_widget/setting.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';
import 'package:invest_cal/src/services/trade.service.dart';
import 'package:invest_cal/src/utils/number.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';
import 'package:uuid/uuid.dart';

class DCAScreen extends StatefulWidget {
  const DCAScreen({super.key, required this.id});
  final String id;

  @override
  State<DCAScreen> createState() => _DCAScreenState();
}

class _DCAScreenState extends State<DCAScreen> {
  late DCAController controller;
  final _scrollController = ScrollController();
  bool _isLoading = true;
  TradeCommand? trade;

  @override
  void initState() {
    super.initState();
    _loadTrade();
  }

  Future<void> _loadTrade() async {
    trade = await TradeService.get(widget.id);
    if (trade != null) {
      controller = Get.put(DCAController(trade: trade!), tag: widget.id);
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    super.dispose();
    Get.delete<DCAController>(tag: widget.id);
  }

  // VoidCallback _formatAmount(TextEditingController controller) {
  //   void callback() {
  //     controller.value = formatMoney(controller.text).te;
  //   }

  //   return callback;
  // }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    return PopScope(
      canPop: true,
      // onPopInvokedWithResult: (didPop, result) async {
      //   if (didPop) {
      //     // await controller.save();
      //     Get.back();
      //   }
      // },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: SAppBar(
          // height: 40,
          title: Text("DCA Calculator", textAlign: TextAlign.center),
          // padding: EdgeInsets.only(right),
          leading: IconBack(),
          actions: [
            GestureDetector(
              onTap: () async {
                await controller.save();
                Get.back(result: 'save');
                // Get.find<StorageController>().toggleFavorite(widget.trade.symbol);
              },
              child: Text(
                "Save",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // SIconButton(
            //   child: Icon(
            //     CupertinoIcons.ellipsis,
            //     size: 20,
            //     color: onSurface.withAlpha(128),
            //   ),
            //   onTap: () {

            //   },
            // ),
          ],
        ),

        body: Scrollbar(
          controller: _scrollController,
          thickness: 1,
          thumbVisibility: true,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                    // horizontal: Spacing.medium,
                    bottom: Spacing.large,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // spacing: Spacing.medium,
                    children: [
                      TradeItemWidget(trade: trade!, prefix: "dca-"),

                      SizedBox(height: Spacing.medium),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: Spacing.medium,
                              right: Spacing.medium,
                            ),
                            child: Text(
                              "Trade List",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: Spacing.small),
                          Obx(() {
                            return Column(
                              spacing: Spacing.small,
                              children: [
                                ...controller.commandItems.mapV2(
                                  (e, i) => CommandItemWidget(
                                    controller: controller,
                                    key: Key(e.id),
                                    command: e,
                                    isEntry: i == 0,
                                    // titleStyle: i == 0
                                    //     ? TextStyle(
                                    //         fontWeight: FontWeight.bold,
                                    //         color: onSurface,
                                    //       )
                                    //     : null,
                                    title: i == 0
                                        ? "Entry Trade"
                                        : "DCA Trade #${i}",
                                  ),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: Spacing.medium,
                          left: Spacing.medium,
                          right: Spacing.medium,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CupertinoButton(
                              padding: EdgeInsets.symmetric(
                                horizontal: Spacing.medium,
                                vertical: Spacing.xSmall,
                              ),
                              minimumSize: Size(0, 32),
                              color: onSurface.withAlpha(30),
                              borderRadius: BorderRadius.circular(
                                Spacing.small,
                              ),
                              child: Text(
                                "Add DCA Trade",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                              onPressed: () {
                                controller.addCommand(null);
                              },
                            ),
                            SizedBox(height: Spacing.medium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

var _statusItems = CommandStatus.values.map((e) => e.name).toList();

class CommandItemWidget extends StatefulWidget {
  const CommandItemWidget({
    super.key,
    required this.command,
    required this.title,
    this.isEntry = false,
    this.titleStyle,
    required this.controller,
  });

  final Command command;
  final String title;
  final bool isEntry;
  final TextStyle? titleStyle;
  final DCAController controller;

  @override
  State<CommandItemWidget> createState() => _CommandItemWidgetState();
}

class _CommandItemWidgetState extends State<CommandItemWidget> {
  // late final AnimationController _controller;
  // late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // _controller = AnimationController(
    //   vsync: this,
    //   duration: const Duration(milliseconds: 300),
    // );
    // _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final command = widget.command;
    bool enabled = command.enabled;
    bool isLocked = command.isLocked;
    bool isExpanded = command.isExpanded;

    final _color = command.takeProfit == 0
        ? onSurface
        : command.pnl > 0
        ? Constants.green
        : Constants.red;

    final _isActive = widget.isEntry ? true : command.isActive;
    var colorCheckbox = widget.isEntry
        ? onSurface.withAlpha(50)
        : _isActive
        ? Constants.green
        : onSurface.withAlpha(128);

    return Opacity(
      opacity: enabled ? 1 : 0.3,
      child: Container(
        // margin: EdgeInsets.only(top: Spacing.small),
        padding: EdgeInsets.only(bottom: Spacing.medium, top: Spacing.small),
        decoration: BoxDecoration(
          color: onSurface.withAlpha(10),
          borderRadius: BorderRadius.circular(Spacing.xSmall),
        ),
        child: Column(
          // spacing: Spacing.small,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                command.setIsExpanded(!isExpanded);
                setState(() {});
              },
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: Spacing.medium,
                  right: Spacing.small,
                ),
                child: Row(
                  children: [
                    Row(
                      spacing: Spacing.xSmall,
                      children: [
                        GestureDetector(
                          onTap: widget.isEntry
                              ? null
                              : () {
                                  command.setIsActive(!command.isActive);
                                },
                          child: Icon(
                            _isActive
                                ? Icons.check_box
                                : Icons.check_box_outline_blank,
                            size: 20,
                            color: colorCheckbox,
                          ),
                        ),
                        Text(
                          widget.title,
                          style:
                              TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: onSurface.withAlpha(128),
                              ).copyWith(
                                color: widget.titleStyle?.color,
                                fontSize: widget.titleStyle?.fontSize,
                                fontWeight: widget.titleStyle?.fontWeight,
                              ),
                        ),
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
                        SIconButton(
                          child: Icon(
                            isLocked
                                ? CupertinoIcons.lock_fill
                                : CupertinoIcons.lock_open_fill,
                            size: 20,
                            color: Constants.green,
                          ),
                          onTap: () {
                            widget.command.setIsLocked(!isLocked);
                          },
                        ),
                      ],
                    ),
                    Spacer(),
                    if (!widget.isEntry)
                      SIconButton(
                        // disabled: isLocked,
                        child: Icon(
                          CupertinoIcons.xmark,
                          size: 16,
                          color: Colors.red,
                        ),
                        onTap: () {
                          if (command.isActive) {
                            Modal.showSnackBar(
                              context: context,
                              message: Text(
                                "This item is Active, you can't remove it",
                              ),
                            );
                            return;
                          }

                          if (isLocked) {
                            Modal.showSnackBar(
                              context: context,
                              message: Text(
                                "This item is Locked, please unlock it first",
                              ),
                            );
                            return;
                          }

                          Cupertino.showAlertDialog(
                            context: context,
                            title: Text("Remove Trade"),
                            content: Text(
                              "Are you sure you want to remove this trade?",
                            ),
                            actions: [
                              CupertinoDialogAction(
                                child: Text("Cancel"),
                                onPressed: () {
                                  Get.back();
                                },
                              ),
                              CupertinoDialogAction(
                                child: Text("Remove"),
                                isDestructiveAction: true,
                                onPressed: () {
                                  widget.controller.removeCommand(
                                    widget.command,
                                  );
                                  Get.back();
                                },
                              ),
                            ],
                          );
                        },
                      ),
                    if (!widget.isEntry)
                      SSwitch(
                        // disabled: isLocked,
                        width: 25,
                        height: 15,
                        value: widget.command.enabled,
                        onChanged: (value) {
                          // if (command.isActive) {
                          //   Modal.showSnackBar(
                          //     context: context,
                          //     message: Text(
                          //       "This item is Active, you can't hide it",
                          //     ),
                          //   );

                          //   return;
                          // }
                          widget.command.setEnabled(value);
                        },
                      ),
                    AnimatedRotation(
                      turns: isExpanded ? 0 : -0.5,
                      duration: const Duration(milliseconds: 200),
                      child: SIconButton(
                        child: Icon(
                          CupertinoIcons.chevron_down,
                          size: 16,
                          color: onSurface.withAlpha(128),
                        ),
                        // onTap: () {
                        //   setState(() {
                        //     open = !open;
                        //   });
                        // },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ClipRect(
              child: AnimatedAlign(
                alignment: Alignment.topCenter,
                duration: const Duration(milliseconds: 200),
                heightFactor: isExpanded ? 1 : 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.medium,
                      ),
                      child: Row(
                        spacing: Spacing.small,
                        children: [
                          Expanded(
                            child: TradeInput(
                              enabled: !isLocked && enabled,
                              initialValue: command.entryPrice
                                  .toStringOrEmpty(),
                              label: "Entry Price",
                              onChanged: (value) {
                                command.setEntryPrice(value);
                              },
                            ),
                          ),
                          Expanded(
                            child: TradeInput(
                              enabled: !isLocked && enabled,
                              initialValue: command.size.toStringOrEmpty(),
                              label: "Size",
                              onChanged: (value) {
                                command.setSize(value);
                              },
                            ),
                          ),
                          SizedBox(
                            width: 100,
                            child: TradeInfo(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              label: "Margin",
                              value: Text(formatMoney(command.margin).text),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Row(spacing: Spacing.small, children: [

                    //   ],
                    // ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.medium,
                      ),
                      child: Row(
                        spacing: Spacing.small,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!widget.isEntry)
                            Expanded(
                              child: TradeInfo(
                                label: "Average Entry Price",
                                value: Text(formatMoney(command.priceAvg).text),
                              ),
                            ),

                          Expanded(
                            child: TradeInput(
                              enabled: !isLocked && enabled,
                              initialValue: command.takeProfit
                                  .toStringOrEmpty(),
                              label: "Take Profit",
                              onChanged: (value) {
                                command.setTakeProfit(value);
                              },
                            ),
                          ),
                          // if (widget.isEntry) Expanded(child: SizedBox()),
                          SizedBox(
                            width: 100,
                            child: TradeInfo(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              value: Text(
                                command.takeProfit == 0
                                    ? "--"
                                    : formatMoney(command.pnl).text,
                                style: TextStyle(
                                  color: _color,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              label: "PNL",
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.medium,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TradeInfo(
                              label: "Liq.Price",
                              value: Text(
                                command.liqPrice < 0
                                    ? "--"
                                    : formatMoney(command.liqPrice).text,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // if (!widget.isEntry) ...[
                    //   SizedBox(height: Spacing.small),
                    //   Row(
                    //     spacing: Spacing.small,
                    //     children: [
                    //       Expanded(
                    //         child: SDropdown(
                    //           itemBuilder: (context, toggle) => Column(
                    //             children: List.generate(
                    //               _statusItems.length,
                    //               (index) => Text("ádfsdf"),
                    //             ),
                    //           ),
                    //           builder: (context) => SButton(
                    //             disabled: !enabled,
                    //             // onTap: () {},
                    //             color: ButtonColor.grey,
                    //             // padding: EdgeInsets.symmetric(
                    //             //   vertical: 3,
                    //             // ),
                    //             child: Row(
                    //               spacing: Spacing.xSmall,
                    //               children: [
                    //                 Text("Active", style: TextStyle(fontSize: 12)),
                    //                 Icon(
                    //                   CupertinoIcons.chevron_down,
                    //                   size: 14,
                    //                   fontWeight: FontWeight.bold,
                    //                 ),
                    //               ],
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //       Expanded(
                    //         child: SButton(
                    //           disabled: !enabled,
                    //           onTap: () {},
                    //           color: ButtonColor.grey,
                    //           child: Text(
                    //             "Split Trades",
                    //             style: TextStyle(fontSize: 12),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ],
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

class TradeInput extends StatefulWidget {
  const TradeInput({
    super.key,
    this.onChanged,
    this.initialValue,
    required this.label,
    this.value,
    this.enabled = true,
    this.signed = false,
    this.controller,
    this.suffix,
    this.autofocus = false,
  });
  final TextEditingController? controller;
  final String label;
  final String? initialValue;
  final Function(double)? onChanged;
  final bool enabled;
  final String? value;
  final bool signed;
  final Widget? suffix;
  final bool autofocus;

  @override
  State<TradeInput> createState() => _TradeInputState();
}

class _TradeInputState extends State<TradeInput> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final primary = Theme.of(context).colorScheme.primary;
    return TextFormField(
      initialValue: widget.initialValue,
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      showCursor: _focusNode.hasFocus,
      keyboardType: TextInputType.numberWithOptions(
        decimal: true,
        signed: widget.signed,
      ),
      inputFormatters: [
        widget.signed
            ? FilteringTextInputFormatter.allow(RegExp(r'^-?\d*[,|.]?\d{0,5}'))
            : FilteringTextInputFormatter.allow(RegExp(r'^\d*[,|.]?\d{0,5}')),
      ],
      controller:
          widget.controller ??
          (widget.value != null
              ? TextEditingController(text: widget.value)
              : null),
      enabled: widget.enabled,
      style: TextStyle(
        fontSize: 14,
        color: widget.enabled ? onSurface : onSurface,
      ),
      decoration: InputDecoration(
        labelText: widget.label,
        border: InputBorder.none,
        labelStyle: TextStyle(color: onSurface.withAlpha(128)),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: onSurface.withAlpha(50)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: primary),
        ),
        suffix: widget.suffix,
      ),
      onChanged: (value) {
        widget.onChanged?.call(
          double.tryParse(value.replaceAll(',', '.')) ?? 0,
        );
      },
      
    );
  }
}

class TradeInfo extends StatelessWidget {
  const TradeInfo({
    super.key,
    required this.label,
    required this.value,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });
  final String label;
  final Widget value;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final primary = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: crossAxisAlignment,
        spacing: Spacing.xSmall,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: onSurface.withAlpha(128)),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: DefaultTextStyle(
              style: TextStyle(fontSize: 14, color: onSurface),
              child: value,
            ),
          ),
        ],
      ),
    );
  }
}

class _InforItem extends StatelessWidget {
  const _InforItem({
    super.key,
    required this.label,
    required this.value,
    this.valueStyle,
  });
  final String label;
  final String value;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.xSmall,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: onSurface.withAlpha(128)),
        ),
        DefaultTextStyle(
          child: Text(value, style: valueStyle),
          style: TextStyle(fontSize: 16, color: onSurface),
        ),
      ],
    );
  }
}

class DCAController extends GetxController {
  late TradeCommand trade;

  final RxList<Command> _commandItems = <Command>[].obs;

  final _stopPrice = 0.0.obs;
  final _profit = 0.0.obs;
  // final _type = TradeType.buy.obs;
  final _totalAmount = 0.0.obs;
  final _totalCryptoAmount = 0.0.obs;
  final _lastAvgPrice = 0.0.obs;
  final _totalMargin = 0.0.obs;

  DCAController({required this.trade}) {
    final temp = trade.commands;
    for (var i = 0; i < temp.length; i++) {
      final item = temp[i];
      addCommand(item);
    }

    // stopPrice = trade.stopPrice > 0 ? trade.stopPrice : trade.entryPrice;
    calculate();
  }

  @override
  void onInit() {
    super.onInit();
    everAll([_stopPrice], (value) {
      calculate();
    });
  }

  List<Command> get commandItems => _commandItems;
  double get stopPrice => _stopPrice.value;
  double get profit => _profit.value;
  double get totalAmount => _totalAmount.value;
  double get totalCryptoAmount => _totalCryptoAmount.value;
  double get lastAvgPrice => _lastAvgPrice.value;
  double get totalMargin => _totalMargin.value;

  set lastAvgPrice(double value) {
    _lastAvgPrice.value = value;
  }

  set totalAmount(double value) {
    _totalAmount.value = value;
  }

  set totalCryptoAmount(double value) {
    _totalCryptoAmount.value = value;
  }

  set stopPrice(double value) {
    _stopPrice.value = value;
  }

  set commandItems(List<Command> value) {
    _commandItems.value = value;
  }

  set profit(double value) {
    _profit.value = value;
  }

  set totalMargin(double value) {
    _totalMargin.value = value;
  }

  void addCommand(Command? item) {
    final newObj =
        item ??
        Command(
          id: Uuid().v4(),
          size: commandItems.last.size,
          margin: commandItems.last.margin,
          entryPrice: commandItems.last.entryPrice,
          leverage: commandItems.last.leverage,
          takeProfit: commandItems.last.takeProfit,
          // priceAvg: commandItems.last.priceAvg,
        );
    newObj.listen(() {
      calculate();
    });

    _commandItems.add(newObj);
    trade.commands = _commandItems;
    calculate();
  }

  void removeCommand(Command item) {
    _commandItems.remove(item);
    calculate();
  }

  void calculate() {
    final command = commandItems.first;

    if (command.entryPrice == 0) {
      return;
    }

    command.cryptoAmount = command.size / command.entryPrice;

    lastAvgPrice = 0;
    totalAmount = 0;
    totalCryptoAmount = 0;
    totalMargin = 0;
    for (var i = 0; i < _commandItems.length; i++) {
      final item = _commandItems[i];
      // final prev = _commandItems[i - 1];

      // if (item.price == 0 || item.amount == 0) {
      //   break;
      // }
      if (item.entryPrice == 0) continue;

      final _totalCryptoAmount =
          totalCryptoAmount + item.size / item.entryPrice;
      final _totalAmount = totalAmount + item.size;
      final _lastAvgPrice = _totalAmount / _totalCryptoAmount;

      item.priceAvg = _lastAvgPrice;
      item.cryptoAmount = _totalCryptoAmount;
      item.margin = item.size / item.leverage;

      if (item.enabled) {
        totalMargin += item.margin;
        totalCryptoAmount = _totalCryptoAmount;
        totalAmount = _totalAmount;
        lastAvgPrice = _lastAvgPrice;
      }
      if (trade.type == TradeType.buy) {
        item.pnl =
            ((item.takeProfit - _lastAvgPrice) * _totalCryptoAmount) * 0.99;
      } else {
        item.pnl =
            ((_lastAvgPrice - item.takeProfit) * _totalCryptoAmount) * 0.99;
      }

      item.liqPrice = calculateLiqPrice(
        type: trade.type,
        priceAvg: item.priceAvg,
        size: totalAmount,
        totalMargin: 350,
      );
    }

    // if (trade.type == TradeType.buy) {
    //   profit = ((stopPrice - lastAvgPrice) * totalCryptoAmount);
    // } else {
    //   profit = ((lastAvgPrice - stopPrrice) * totalCryptoAmount);
    // }

    _commandItems.refresh();

    final _tag = "dca-${trade.id}";

    if (Get.isRegistered<TradeItemController>(tag: _tag)) {
      Get.find<TradeItemController>(tag: _tag).updateTrade(trade);
    }
  }

  Future<void> save() async {
    // trade.stopPrice = stopPrice;
    // trade.roi = (profit / totalMargin) * 100;
    // trade.pnl = profit;
    await TradeService.update(trade);
    final _tag = trade.id;

    if (Get.isRegistered<TradeItemController>(tag: _tag)) {
      Get.find<TradeItemController>(tag: _tag).updateTrade(trade);
    }
  }
}

extension CommandX on Command {
  // double get price => this.price;
  // double get amount => this.amount;

  void setEntryPrice(double value) {
    entryPrice = value;
    listener?.call();
  }

  // void setMargin(double value) {
  //   margin = value;
  //   listener?.call();
  // }

  void setSize(double value) {
    size = value;
    listener?.call();
  }

  void setIsActive(bool value) {
    isActive = value;
    listener?.call();
  }

  void setEnabled(bool value) {
    enabled = value;
    listener?.call();
  }

  void setTakeProfit(double value) {
    takeProfit = value;
    listener?.call();
  }

  void setIsLocked(bool value) {
    isLocked = value;
    listener?.call();
  }

  void setIsExpanded(bool value) {
    isExpanded = value;
  }

  void listen(Function() callback) {
    listener = callback;
  }
}

double calculateLiqPrice({
  required TradeType type,
  required double priceAvg,
  required double size,
  required double totalMargin,
}) {
  if (type == TradeType.buy) {
    return priceAvg * (1 - totalMargin / size) * 0.99;
  } else {
    return priceAvg * (1 + totalMargin / size) * 0.99;
  }
}
