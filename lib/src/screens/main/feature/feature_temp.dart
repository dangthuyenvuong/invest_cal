import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:core/extensions/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invest_cal/src/controllers/crypto.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/feature/model.dart';
import 'package:invest_cal/src/models/price/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/container_wrap.dart';
import 'package:invest_cal/src/screens/_widget/select_symbol_bottom_sheet.dart';
import 'package:invest_cal/src/screens/main/feature/isolated_cross_bottom_sheet.dart';
import 'package:invest_cal/src/screens/main/feature/margin_bottom_sheet.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';
import 'package:invest_cal/src/services/trade.service.dart';
import 'package:invest_cal/src/utils/number.dart';
import 'package:uuid/uuid.dart';

var _redColor = Color(0xFFf6455d);
var _greenColor = Color(0xFF2cbe85);

class FeatureScreen extends StatefulWidget {
  const FeatureScreen({super.key});

  @override
  State<FeatureScreen> createState() => _FeatureScreenState();
}

class _FeatureScreenState extends State<FeatureScreen> {
  // final PriceController controller = Get.put(PriceController());
  String _symbol = "BTCUSDT";
  final sizeController = CustomInputController();
  final priceController = CustomInputController();
  final cryptoController = Get.find<CryptoController>();
  final tradeController = Get.find<TradeController>();
  late FeatureController featureController;
  UpdatePriceEvent? priceEvent;

  @override
  void initState() {
    super.initState();
    featureController = Get.put(
      FeatureController(balance: 316.46, symbol: _symbol),
      permanent: false,
    );
    cryptoController.updatePrice(_symbol, updatePrice);
    // sizeController.text = featureController.featureInput.percent.toString();
  }

  void updatePrice(UpdatePriceEvent event) {
    setState(() {
      priceEvent = event;
    });
  }

  @override
  void dispose() {
    Get.delete<PriceController>();
    sizeController.dispose();
    priceController.dispose();
    cryptoController.removeUpdatePrice(_symbol, updatePrice);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final trades = tradeController.trades;
    final priceText = priceEvent != null
        ? (priceEvent!.price < 10
              ? priceEvent!.price.toStringAsFixed(5)
              : priceEvent!.priceText)
        : "--";
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            var result = await Modal.showBottomSheet<String>(
                              size: 0.85,
                              draggableScrollable: true,
                              context: context,
                              builder: (context, controller) =>
                                  SelectSymbolBottomSheet(
                                    scrollController: controller,
                                  ),
                            );

                            cryptoController.removeUpdatePrice(
                              _symbol,
                              updatePrice,
                            );

                            _symbol = result ?? _symbol;
                            featureController.symbol = _symbol;

                            cryptoController.updatePrice(_symbol, updatePrice);
                            setState(() {});
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Text(
                            _symbol,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, size: 20),
                        // Spacer(),
                        // SIconButton(
                        //   child: Icon(Icons.settings, size: 20),
                        //   onTap: () {
                        //     // Get.to(() => ChatScreen());
                        //   },
                        // ),
                      ],
                    ),
                  ),
                  SizedBox(height: Spacing.small),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Spacing.medium,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(width: 150),
                            // Container(
                            //   width: 150,
                            //   child: Row(
                            //     mainAxisAlignment:
                            //         MainAxisAlignment.spaceBetween,
                            //     children: [
                            //       Text(
                            //         "Price \n(USDT)",
                            //         style: TextStyle(
                            //           fontSize: 12,
                            //           color: onSurface.withAlpha(100),
                            //         ),
                            //       ),
                            //       Text(
                            //         "Size \n(USDT)",
                            //         textAlign: TextAlign.right,
                            //         style: TextStyle(
                            //           fontSize: 12,
                            //           color: onSurface.withAlpha(100),
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            // SizedBox(height: Spacing.small),
                            // Container(
                            //   width: 150,
                            //   // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            //   decoration: BoxDecoration(
                            //     color: _redColor.withAlpha(10),
                            //     // borderRadius: BorderRadius.circular(10),
                            //   ),
                            //   child: Obx(() {
                            //     return Column(
                            //       spacing: Spacing.xSmall,
                            //       children: List.generate(
                            //         min(controller.sellPrices.length, 7),
                            //         (index) => _SellPriceItem(
                            //           key: Key(
                            //             controller.sellPrices[index].id
                            //                 .toString(),
                            //           ),
                            //           isSell: true,
                            //           price: controller.sellPrices[index],
                            //         ),
                            //       ),
                            //     );
                            //   }),
                            // ),
                            Container(
                              width: 150,
                              padding: EdgeInsets.symmetric(
                                vertical: Spacing.medium,
                              ),
                              alignment: Alignment.center,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        priceText,
                                        style: TextStyle(
                                          fontSize: 18,
                                          color:
                                              priceEvent?.status ==
                                                  CryptoStatus.incre
                                              ? _greenColor
                                              : priceEvent?.status ==
                                                    CryptoStatus.decre
                                              ? _redColor
                                              : onSurface,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (priceEvent?.status ==
                                          CryptoStatus.incre)
                                        Icon(
                                          CupertinoIcons.arrow_up,
                                          size: 20,
                                          color: _greenColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      if (priceEvent?.status ==
                                          CryptoStatus.decre)
                                        Icon(
                                          CupertinoIcons.arrow_down,
                                          size: 20,
                                          color: _redColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            _IntroLine(label: "Personal Rule"),
                            // _IntroLine(label: "MA(25)"),
                            // _IntroLine(label: "MA(99)"),
                            // Container(
                            //   width: 150,
                            //   // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            //   decoration: BoxDecoration(
                            //     color: _greenColor.withAlpha(10),
                            //     // borderRadius: BorderRadius.circular(10),
                            //   ),
                            //   child: Obx(() {
                            //     return Column(
                            //       spacing: Spacing.xSmall,
                            //       children: List.generate(
                            //         min(controller.buyPrices.length, 7),
                            //         (index) => _SellPriceItem(
                            //           key: Key(
                            //             controller.buyPrices[index].id
                            //                 .toString(),
                            //           ),
                            //           isSell: false,
                            //           price: controller.buyPrices[index],
                            //         ),
                            //       ),
                            //     );
                            //   }),
                            // ),
                            // Container(
                            //   width: 150,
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

                            //     ],
                            //   ),
                            // ),
                            // Container(
                            //   width: 150,
                            //   child: Row(
                            //     children: [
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
                          ],
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InputNumber(
                                controller: priceController,
                                label: "Balance (USDT)",
                              ),
                              SizedBox(height: Spacing.small),
                              Row(
                                spacing: Spacing.small,
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        Modal.showBottomSheet(
                                          context: context,
                                          builder: (context, controller) =>
                                              IsolatedCrossBottomSheet(),
                                        );
                                      },
                                      behavior: HitTestBehavior.opaque,
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.symmetric(
                                          vertical: Spacing.xSmall,
                                          horizontal: Spacing.mediumSmall,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            Spacing.small,
                                          ),
                                          border: Border.all(
                                            color: onSurface.withAlpha(30),
                                          ),
                                        ),
                                        child: Obx(() {
                                          final featureInput =
                                              featureController.featureSetting;
                                          return Text(
                                            featureInput
                                                .featureType
                                                .name
                                                .capitalizeFirst!,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: onSurface,
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        Modal.showBottomSheet(
                                          context: context,
                                          builder: (context, controller) =>
                                              MarginBottomSheet(
                                                initialLeverage:
                                                    featureController
                                                        .featureSetting
                                                        .leverage,
                                              ),
                                        );
                                      },
                                      behavior: HitTestBehavior.opaque,
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.symmetric(
                                          vertical: Spacing.xSmall,
                                          horizontal: Spacing.mediumSmall,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            Spacing.small,
                                          ),
                                          border: Border.all(
                                            color: onSurface.withAlpha(30),
                                          ),
                                        ),
                                        child: Obx(() {
                                          return Text(
                                            "${featureController.featureSetting.leverage}X",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: onSurface,
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                  // Container(
                                  //   alignment: Alignment.center,
                                  //   padding: EdgeInsets.symmetric(
                                  //     vertical: Spacing.xSmall,
                                  //     horizontal: Spacing.mediumSmall,
                                  //   ),
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.circular(
                                  //       Spacing.small,
                                  //     ),
                                  //     border: Border.all(
                                  //       color: onSurface.withAlpha(30),
                                  //     ),
                                  //   ),
                                  //   child: Text(
                                  //     "S",
                                  //     style: TextStyle(
                                  //       fontSize: 12,
                                  //       color: onSurface,
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                              SizedBox(height: Spacing.small),

                              // Container(
                              //   alignment: Alignment.center,
                              //   clipBehavior: Clip.hardEdge,
                              //   decoration: BoxDecoration(
                              //     borderRadius: BorderRadius.circular(
                              //       Spacing.small,
                              //     ),
                              //     border: Border.all(
                              //       color: onSurface.withAlpha(30),
                              //     ),
                              //   ),
                              //   child: Row(
                              //     children: [
                              //       Expanded(
                              //         child: Container(
                              //           height: 25,
                              //           // width: double.infinity,
                              //           alignment: Alignment.center,
                              //           padding: EdgeInsets.symmetric(
                              //             vertical: Spacing.xSmall,
                              //             horizontal: Spacing.mediumSmall,
                              //           ),
                              //           decoration: BoxDecoration(
                              //             color: onSurface.withAlpha(30),
                              //             borderRadius: BorderRadius.only(
                              //               topLeft: Radius.circular(
                              //                 Spacing.small,
                              //               ),
                              //               bottomLeft: Radius.circular(
                              //                 Spacing.small,
                              //               ),
                              //             ),
                              //           ),
                              //           child: Text(
                              //             "Mở",
                              //             style: TextStyle(
                              //               fontSize: 12,
                              //               color: onSurface.withAlpha(100),
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //       Transform.rotate(
                              //         angle: -pi / 2,
                              //         child: ClipPath(
                              //           clipper: _TriangleClipper(),
                              //           child: Container(
                              //             width: 25,
                              //             height: 25,
                              //             color: onSurface.withAlpha(30),
                              //           ),
                              //         ),
                              //       ),
                              //       Transform.rotate(
                              //         angle: pi / 2,
                              //         child: ClipPath(
                              //           clipper: _TriangleClipper(),
                              //           child: Container(
                              //             width: 25,
                              //             height: 25,
                              //             color: onSurface.withAlpha(30),
                              //           ),
                              //         ),
                              //       ),
                              //       Expanded(
                              //         child: Container(
                              //           height: 25,
                              //           // width: double.infinity,
                              //           alignment: Alignment.center,
                              //           padding: EdgeInsets.symmetric(
                              //             vertical: Spacing.xSmall,
                              //             horizontal: Spacing.mediumSmall,
                              //           ),
                              //           decoration: BoxDecoration(
                              //             color: onSurface.withAlpha(30),
                              //             borderRadius: BorderRadius.only(
                              //               topRight: Radius.circular(
                              //                 Spacing.small,
                              //               ),
                              //               bottomRight: Radius.circular(
                              //                 Spacing.small,
                              //               ),
                              //             ),
                              //           ),
                              //           child: Text(
                              //             "Đóng",
                              //             style: TextStyle(
                              //               fontSize: 12,
                              //               color: onSurface.withAlpha(100),
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              // SizedBox(height: Spacing.small),
                              // Row(
                              //   mainAxisAlignment:
                              //       MainAxisAlignment.spaceBetween,
                              //   spacing: Spacing.medium,
                              //   children: [
                              //     Text(
                              //       "Available Balance",
                              //       style: TextStyle(
                              //         fontSize: 12,
                              //         color: onSurface.withAlpha(100),
                              //       ),
                              //     ),
                              //     Obx(() {
                              //       final balance =
                              //           featureController.featureInput.balance;
                              //       return Text(
                              //         "${formatMoney(balance).text} USDT",
                              //         style: TextStyle(
                              //           fontSize: 12,
                              //           color: onSurface,
                              //         ),
                              //       );
                              //     }),
                              //   ],
                              // ),
                              // SizedBox(height: Spacing.small),
                              // ContainerWrap(
                              //   padding: EdgeInsets.symmetric(
                              //     vertical: Spacing.xSmall,
                              //     horizontal: Spacing.mediumSmall,
                              //   ),
                              //   child: Row(
                              //     children: [
                              //       Icon(
                              //         Icons.info_rounded,
                              //         size: 14,
                              //         color: onSurface.withAlpha(100),
                              //       ),
                              //       Expanded(
                              //         child: Text(
                              //           "Market",
                              //           textAlign: TextAlign.center,
                              //           style: TextStyle(
                              //             fontSize: 12,
                              //             color: onSurface,
                              //           ),
                              //         ),
                              //       ),
                              //       Icon(
                              //         Icons.arrow_drop_down,
                              //         size: 20,
                              //         color: onSurface.withAlpha(100),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              // SizedBox(height: Spacing.small),
                              InputNumber(
                                controller: priceController,
                                label: "Entry Price",
                              ),
                              SizedBox(height: Spacing.small),
                              InputNumber(
                                controller: sizeController,
                                label: "Size (USDT)",
                              ),
                              SizedBox(height: Spacing.small),
                              InputNumber(
                                // controller: sizeController,
                                label: "Take Profit (USDT)",
                              ),
                              // ContainerWrap(
                              //   padding: EdgeInsets.only(
                              //     right: Spacing.xSmall,
                              //     top: Spacing.xSmall,
                              //     bottom: Spacing.xSmall,
                              //   ),
                              //   child: Row(
                              //     children: [
                              //       Expanded(
                              //         child: Row(
                              //           children: [
                              //             SIconButton(
                              //               onTap: () {
                              //                 final value = max(
                              //                   0,
                              //                   featureController
                              //                           .featureInput
                              //                           .percent -
                              //                       1,
                              //                 );
                              //                 featureController.featureInput =
                              //                     featureController.featureInput
                              //                         .copyWith(percent: value);

                              //                 if (value > 0) {
                              //                   sizeController.text = value
                              //                       .toString();
                              //                 } else {
                              //                   sizeController.text = "";
                              //                 }
                              //               },
                              //               child: Icon(
                              //                 CupertinoIcons.minus,
                              //                 size: 14,
                              //                 color: onSurface.withAlpha(100),
                              //               ),
                              //             ),
                              //             Expanded(
                              //               child: TextField(
                              //                 controller: sizeController,
                              //                 textAlign: TextAlign.center,
                              //                 style: TextStyle(fontSize: 12),
                              //                 scrollPadding: EdgeInsets.zero,
                              //                 keyboardType:
                              //                     TextInputType.numberWithOptions(
                              //                       decimal: true,
                              //                     ),
                              //                 inputFormatters: [
                              //                   FilteringTextInputFormatter.allow(
                              //                     RegExp(r'^\d*[,|.]?\d{0,5}'),
                              //                   ),
                              //                 ],
                              //                 onChanged: (value) {
                              //                   // sizeController.suffixText = "";

                              //                   featureController.featureInput =
                              //                       featureController
                              //                           .featureInput
                              //                           .copyWith(
                              //                             size:
                              //                                 double.tryParse(
                              //                                   value
                              //                                       .replaceAll(
                              //                                         ',',
                              //                                         '.',
                              //                                       ),
                              //                                 ) ??
                              //                                 0,
                              //                           );
                              //                 },
                              //                 decoration: InputDecoration(
                              //                   isDense: true,
                              //                   contentPadding: EdgeInsets.only(
                              //                     top: 4,
                              //                     bottom: 0,
                              //                   ),
                              //                   border: InputBorder.none,
                              //                   // labelText: "Take Profit",
                              //                   label: Center(
                              //                     child: Text(
                              //                       "Size (USDT)",
                              //                       style: TextStyle(
                              //                         fontSize: 14,
                              //                       ),
                              //                     ),
                              //                   ),
                              //                   labelStyle: TextStyle(
                              //                     fontSize: 12,
                              //                     color: onSurface.withAlpha(
                              //                       100,
                              //                     ),
                              //                   ),
                              //                 ),
                              //               ),
                              //               // child: Column(
                              //               //   children: [
                              //               //     Text(
                              //               //       "Size (USDT)",
                              //               //       style: TextStyle(
                              //               //         fontSize: 12,
                              //               //         color: onSurface.withAlpha(100),
                              //               //       ),
                              //               //     ),
                              //               //     Text(
                              //               //       "18%",
                              //               //       style: TextStyle(
                              //               //         fontSize: 12,
                              //               //         color: onSurface,
                              //               //       ),
                              //               //     ),
                              //               //   ],
                              //               // ),
                              //             ),
                              //             SIconButton(
                              //               onTap: () {
                              //                 final value = min(
                              //                   100,
                              //                   featureController
                              //                           .featureInput
                              //                           .percent +
                              //                       1,
                              //                 );
                              //                 featureController.featureInput =
                              //                     featureController.featureInput
                              //                         .copyWith(percent: value);

                              //                 if (value > 0) {
                              //                   sizeController.text = value
                              //                       .toString();
                              //                 } else {
                              //                   sizeController.text = "";
                              //                 }
                              //               },
                              //               child: Icon(
                              //                 CupertinoIcons.plus,
                              //                 size: 14,
                              //                 color: onSurface.withAlpha(100),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ),
                              //       Container(
                              //         padding: EdgeInsets.only(
                              //           left: Spacing.small,
                              //         ),
                              //         decoration: BoxDecoration(
                              //           border: Border(
                              //             left: BorderSide(
                              //               color: onSurface.withAlpha(10),
                              //             ),
                              //           ),
                              //         ),
                              //         child: Row(
                              //           children: [
                              //             Text(
                              //               "USDT",
                              //               style: TextStyle(
                              //                 fontSize: 12,
                              //                 color: onSurface.withAlpha(100),
                              //               ),
                              //             ),
                              //             Icon(
                              //               Icons.arrow_drop_down,
                              //               size: 20,
                              //               color: onSurface.withAlpha(100),
                              //             ),
                              //           ],
                              //         ),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              // Obx(() {
                              //   final featureInput = featureController.featureInput;
                              //   final volumePercent = featureInput.percent;
                              //   return Slider(
                              //     padding: EdgeInsets.symmetric(
                              //       vertical: Spacing.medium,
                              //       horizontal: Spacing.mediumSmall,
                              //     ),
                              //     value: volumePercent.toDouble(),
                              //     onChanged: (value) {
                              //       HapticFeedback.selectionClick();

                              //       final volume = value.toInt();

                              //       featureController.featureInput =
                              //           featureController.featureInput.copyWith(
                              //             percent: volume,
                              //           );

                              //       if (volume > 0) {
                              //         sizeController.text = volume.toString();
                              //       } else {
                              //         sizeController.text = "";
                              //       }
                              //     },
                              //     min: 0,
                              //     max: 100,
                              //     activeColor: onSurface,
                              //     inactiveColor: onSurface.withAlpha(10),

                              //   );
                              // }),
                              // SizedBox(height: Spacing.small),
                              // Row(
                              //   mainAxisAlignment:
                              //       MainAxisAlignment.spaceBetween,
                              //   children: [
                              //     Row(
                              //       spacing: Spacing.xSmall,
                              //       children: [
                              //         Icon(Icons.check_box, size: 14),
                              //         Text(
                              //           "TP/SL",
                              //           style: TextStyle(fontSize: 12),
                              //         ),
                              //       ],
                              //     ),
                              //     Row(
                              //       children: [
                              //         Text(
                              //           "Advanced",
                              //           style: TextStyle(fontSize: 12),
                              //         ),
                              //         Icon(Icons.arrow_drop_down, size: 20),
                              //       ],
                              //     ),
                              //   ],
                              // ),
                              // SizedBox(height: Spacing.small),
                              // _TPSL(label: "Take Profit"),
                              // SizedBox(height: Spacing.small),
                              // _TPSL(label: "Stop Loss"),
                              SizedBox(height: Spacing.medium),
                              Obx(() {
                                final maxBalance = featureController.maxBalance;
                                return Column(
                                  spacing: Spacing.xSmall,
                                  children: [
                                    _Line(
                                      label: "Liq.Price",
                                      value:
                                          "${formatMoney(featureController.liquidationPriceLong).text} USDT",
                                      isUnderline: true,
                                    ),
                                    // _Line(
                                    //   label: "Max Balance",
                                    //   value:
                                    //       "${formatMoney(maxBalance).text} USDT",
                                    // ),
                                    _Line(
                                      label: "Margin",
                                      value:
                                          "${formatMoney(featureController.featureInput.margin).text} USDT",
                                      isUnderline: true,
                                    ),
                                  ],
                                );
                              }),
                              SizedBox(height: Spacing.mediumSmall),
                              SizedBox(
                                width: double.infinity,
                                child: CupertinoButton(
                                  color: _greenColor,
                                  minimumSize: Size(0, 40),
                                  borderRadius: BorderRadius.circular(
                                    Spacing.small,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: Spacing.xSmall,
                                    horizontal: Spacing.medium,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Buy/Long",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Obx(() {
                                        final size =
                                            featureController.featureInput.size;

                                        if (size == 0) return SizedBox();
                                        return Text(
                                          "≈ ${formatMoney(size).text} USDT",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                  onPressed: () async {
                                    await featureController.createOrder(
                                      type: TradeType.buy,
                                      symbol: _symbol,
                                      entryPrice: double.tryParse(
                                        priceController.text.replaceAll(
                                          ',',
                                          '.',
                                        ),
                                      ),
                                    );

                                    priceController.text = "";
                                    sizeController.text = "";
                                  },
                                ),
                              ),
                              SizedBox(height: Spacing.medium),
                              Obx(() {
                                final maxBalance = featureController.maxBalance;
                                return Column(
                                  spacing: Spacing.xSmall,
                                  children: [
                                    _Line(
                                      label: "Liq.Price",
                                      value:
                                          "${formatMoney(featureController.liquidationPriceShort).text} USDT",
                                      isUnderline: true,
                                    ),
                                    // _Line(
                                    //   label: "Max Balance",
                                    //   value:
                                    //       "${formatMoney(maxBalance).text} USDT",
                                    // ),
                                    _Line(
                                      label: "Margin",
                                      value:
                                          "${formatMoney(featureController.featureInput.margin).text} USDT",
                                      isUnderline: true,
                                    ),
                                  ],
                                );
                              }),
                              SizedBox(height: Spacing.mediumSmall),
                              SizedBox(
                                width: double.infinity,
                                child: CupertinoButton(
                                  color: _redColor,
                                  minimumSize: Size(0, 40),
                                  borderRadius: BorderRadius.circular(
                                    Spacing.small,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: Spacing.xSmall,
                                    horizontal: Spacing.medium,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Sell/Short",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Obx(() {
                                        final size =
                                            featureController.featureInput.size;

                                        if (size == 0) return SizedBox();
                                        return Text(
                                          "≈ ${formatMoney(size).text} USDT",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                  onPressed: () async {
                                    await featureController.createOrder(
                                      type: TradeType.sell,
                                      symbol: _symbol,
                                      entryPrice: double.tryParse(
                                        priceController.text.replaceAll(
                                          ',',
                                          '.',
                                        ),
                                      ),
                                    );

                                    priceController.text = "";
                                    sizeController.text = "";
                                  },
                                ),
                              ),
                              SizedBox(height: Spacing.medium),
                              // GestureDetector(
                              //   onTap: () {
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(
                              //         builder: (context) => CalculatorScreen(),
                              //       ),
                              //     );
                              //   },
                              //   behavior: HitTestBehavior.opaque,
                              //   child: Container(
                              //     alignment: Alignment.centerRight,
                              //     child: Text(
                              //       "Calculator",
                              //       style: TextStyle(
                              //         fontSize: 14,
                              //         color: onSurface.withAlpha(100),
                              //         decoration: TextDecoration.underline,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Spacing.medium),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Spacing.medium,
                      vertical: Spacing.medium,
                    ),
                    // margin: EdgeInsets.only(bottom: Spacing.small),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: onSurface.withAlpha(30)),
                      ),
                    ),
                    child: Obx(() {
                      return Row(
                        spacing: Spacing.medium,
                        children: [
                          Text(
                            "Positions${trades.length > 0 ? " (${trades.length})" : ""}",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // Text(
                          //   "Pending Orders (3)",
                          //   style: TextStyle(
                          //     fontSize: 14,
                          //     fontWeight: FontWeight.w600,
                          //     color: onSurface.withAlpha(100),
                          //   ),
                          // ),
                        ],
                      );
                    }),
                  ),
                  Obx(() {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: tradeController.trades.length,
                      itemBuilder: (context, index) {
                        return TradeItemWidget(
                          trade: tradeController.trades[index],
                        );
                      },
                    );
                  }),
                  SizedBox(height: Spacing.large),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroLine extends StatelessWidget {
  const _IntroLine({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(bottom: Spacing.xSmall),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            decoration: TextDecoration.underline,
            color: onSurface.withAlpha(100),
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    super.key,
    required this.label,
    required this.value,
    this.isUnderline = false,
  });
  final String label;
  final String value;
  final bool isUnderline;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Row(
      children: [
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
          child: Text(
            label,
            style: TextStyle(fontSize: 12, color: onSurface.withAlpha(100)),
          ),
        ),
        Spacer(),
        Text(value, style: TextStyle(fontSize: 12, color: onSurface)),
      ],
    );
  }
}

class _TPSL extends StatelessWidget {
  const _TPSL({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return ContainerWrap(
      padding: EdgeInsets.symmetric(
        vertical: Spacing.xSmall,
        horizontal: Spacing.mediumSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
              scrollPadding: EdgeInsets.zero,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.only(top: 4, bottom: 0),
                border: InputBorder.none,
                // labelText: "Take Profit",
                label: Center(
                  child: Text(label, style: TextStyle(fontSize: 14)),
                ),
                labelStyle: TextStyle(
                  fontSize: 12,
                  color: onSurface.withAlpha(100),
                ),
              ),
            ),
            // child: Text(
            //   "Take Profit",
            //   textAlign: TextAlign.center,
            //   style: TextStyle(
            //     color: onSurface.withAlpha(100),
            //   ),
            // ),
          ),
          Container(
            width: 70,
            padding: EdgeInsets.only(left: Spacing.small),
            margin: EdgeInsets.only(left: Spacing.small),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: onSurface.withAlpha(10))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Gần đúng",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: onSurface),
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  size: 20,
                  color: onSurface.withAlpha(100),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SellPriceItem extends StatelessWidget {
  const _SellPriceItem({super.key, required this.isSell, required this.price});
  final bool isSell;
  final PriceModel price;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final color = isSell ? _redColor : _greenColor;
    return Row(
      children: [
        Expanded(
          child: Text(
            formatMoney(double.parse(price.price)).text,
            style: TextStyle(fontSize: 12, color: color),
          ),
        ),
        Text(
          (double.parse(price.qty) * double.parse(price.price)).toStringAsFixed(
            2,
          ),
          style: TextStyle(fontSize: 12, color: onSurface),
        ),
      ],
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width / 2, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class PriceController extends GetxController {
  RxList<PriceModel> _sellPrices = <PriceModel>[].obs;
  RxList<PriceModel> _buyPrices = <PriceModel>[].obs;

  RxList<PriceModel> get sellPrices => _sellPrices;
  RxList<PriceModel> get buyPrices => _buyPrices;
  Timer? _timer;

  set sellPrices(List<PriceModel> value) {
    _sellPrices.value = value;
  }

  set buyPrices(List<PriceModel> value) {
    _buyPrices.value = value;
  }

  @override
  void onClose() {
    super.onClose();
    _timer?.cancel();
  }

  @override
  void onInit() async {
    super.onInit();
    getPrice();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      getPrice();
    });
  }

  void getPrice() async {
    final response = await Http.get(
      'https://fapi.binance.com/fapi/v1/trades?symbol=BTCUSDT&limit=20',
    );

    final data = (response as List)
        .map<PriceModel>((e) => PriceModel.fromJson(e))
        .toList();

    sellPrices.sublist(0, min(sellPrices.length, 10));
    buyPrices.sublist(0, min(buyPrices.length, 10));

    sellPrices.insertAllAndIgnoreDuplicate(
      data.where((e) => e.isBuyerMaker).toList(),
      (e) => e.id,
    );
    buyPrices.insertAllAndIgnoreDuplicate(
      data.where((e) => !e.isBuyerMaker).toList(),
      (e) => e.id,
    );
  }
}

class FeatureController extends GetxController {
  late String symbol;
  final Rx<FeatureSetting> _featureSetting = FeatureSetting(
    leverage: 20,
    featureType: FeatureType.cross,
  ).obs;
  final Rx<FeatureInput> _featureInput = FeatureInput().obs;
  // Rx<double> _balance = 0.0.obs;
  final Rx<double> _maxBalance = 0.0.obs;
  final Rx<double> _liquidationPriceLong = 0.0.obs;
  final Rx<double> _liquidationPriceShort = 0.0.obs;

  FeatureController({double balance = 0.0, required String symbol}) {
    this.symbol = symbol;
    _featureInput.value = _featureInput.value.copyWith(balance: balance);
    calculator();
  }

  double get liquidationPriceLong => _liquidationPriceLong.value;
  double get liquidationPriceShort => _liquidationPriceShort.value;
  FeatureInput get featureInput => _featureInput.value;
  FeatureSetting get featureSetting => _featureSetting.value;
  double get maxBalance => _maxBalance.value;

  set featureInput(FeatureInput value) {
    _featureInput.value = value;
  }

  set featureSetting(FeatureSetting value) {
    _featureSetting.value = value;
  }

  @override
  void onInit() {
    super.onInit();

    try {
      var data = StorageService.get('featureSetting');

      _featureSetting.value = FeatureSetting.fromJson(data);
      calculator();
    } catch (e) {}

    ever(_featureSetting, (value) {
      StorageService.set('featureSetting', value.toJson());
      calculator();
    });

    ever(_featureInput, (value) {
      calculator();
    });
  }

  calculator() {
    _maxBalance.value = featureInput.balance * featureSetting.leverage;

    final volumePercent = featureInput.percent;

    var margin = 0.0;
    var size = 0.0;

    if (volumePercent > 0) {
      margin = featureInput.balance * volumePercent / 100;
      size = _maxBalance * volumePercent / 100;
    } else {
      size = featureInput.size;
      margin = size / featureSetting.leverage;
    }

    _featureInput.value = _featureInput.value.copyWith(
      size: size,
      margin: margin,
    );

    var entryPrice = Get.find<CryptoController>().getPrice(symbol);
    var leverage = featureSetting.leverage;

    var maintenanceMarginRate = 0.0005;

    if (featureSetting.featureType == FeatureType.isolated) {
      // if (featureInput.price > 0) {
      //   _liquidationPriceLong.value =
      //       featureInput.price *
      //       (1 - featureInput.priceMargin / featureInput.price);
      //   _liquidationPriceShort.value =
      //       featureInput.price *
      //       (1 + featureInput.priceMargin / featureInput.price);
      // }
    } else {
      _liquidationPriceLong.value =
          entryPrice *
          (1 - (1 / leverage) + (maintenanceMarginRate / leverage));
      _liquidationPriceShort.value =
          entryPrice *
          (1 + (1 / leverage) - (maintenanceMarginRate / leverage));
    }

    // _liquidationPrice.value =
  }

  Future<void> createOrder({
    required TradeType type,
    required String symbol,
    double? entryPrice,
  }) async {
    var _entryPrice =
        entryPrice ?? Get.find<CryptoController>().getPrice(symbol);
    // final margin = featureInput.size / featureSetting.leverage;
    if (featureInput.size == 0 || _entryPrice == 0) {
      return;
    }
    final trade = TradeCommand(
      // margin: featureInput.margin,
      // entryPrice: _entryPrice,
      id: Uuid().v4(),
      type: type,
      symbol: symbol,
      // liqPrice: 0,
      // size: featureInput.size,
      commands: [
        Command(
          id: Uuid().v4(),
          isLocked: true,
          isActive: true,
          size: featureInput.size,
          margin: featureInput.margin,
          priceAvg: _entryPrice,
          entryPrice: _entryPrice,
          leverage: featureSetting.leverage.toDouble(),
        ),
      ],
    );

    await TradeService.create(trade);
    Get.find<TradeController>().trades.add(trade);
  }
}
