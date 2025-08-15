import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:core/extensions/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invest_cal/src/controllers/crypto.controller.dart';
import 'package:invest_cal/src/controllers/storage.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/feature/model.dart';
import 'package:invest_cal/src/models/price/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/container_wrap.dart';
import 'package:invest_cal/src/screens/_widget/crypto_price_realtime.dart';
import 'package:invest_cal/src/screens/_widget/select_symbol_bottom_sheet.dart';
import 'package:invest_cal/src/screens/main/feature/isolated_cross_bottom_sheet.dart';
import 'package:invest_cal/src/screens/main/feature/margin_bottom_sheet.dart';
import 'package:invest_cal/src/screens/main/feature/trade_list.dart';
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

class _FeatureScreenState extends State<FeatureScreen>
    with AutomaticKeepAliveClientMixin {
  // final PriceController controller = Get.put(PriceController());
  String _symbol = "BTCUSDT";
  final sizeController = CustomInputController();
  final priceController = CustomInputController();
  final cryptoController = Get.find<CryptoController>();
  final tradeController = Get.find<TradeController>();
  bool isTest = false;
  late FeatureController featureController;
  UpdatePriceEvent? priceEvent;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _symbol = Get.find<StorageController>().selectedSymbol;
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

  void onSelectSymbol(String symbol) {
    Get.find<StorageController>().setSelectedSymbol(symbol);
    setState(() {
      _symbol = symbol;
      featureController.symbol = symbol;
    });
  }

  void createOrder({required TradeType type}) async {
    await featureController.createOrder(
      type: type,
      symbol: _symbol,
      isTest: isTest,
      entryPrice: double.tryParse(priceController.text.replaceAll(',', '.')),
    );

    priceController.text = "";
    sizeController.text = "";
    isTest = false;
    setState(() {});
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
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: Spacing.small),
                  Padding(
                    padding: EdgeInsets.only(right: Spacing.medium),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Spacing.medium,
                      children: [
                        Container(
                          width: 150,
                          padding: const EdgeInsets.only(
                            left: Spacing.medium / 2,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 150),
                              Obx(() {
                                final favorite = Get.find<StorageController>()
                                    .symbolFavorite
                                    .keys
                                    .toList();
                                final selectedSymbol =
                                    Get.find<StorageController>()
                                        .selectedSymbol;
                                return Column(
                                  children: List.generate(favorite.length, (
                                    index,
                                  ) {
                                    return CryptoPriceRealtime(
                                      symbol: favorite[index],
                                      isSelected:
                                          selectedSymbol == favorite[index],
                                      onTap: onSelectSymbol,
                                    );
                                  }),
                                );
                              }),

                              // CryptoPriceRealtime(
                              //   symbol: "ETHUSDT",
                              //   onTap: onSelectSymbol,
                              //   isSelected: _symbol == "ETHUSDT",
                              // ),
                              // // CryptoPriceRealtime(symbol: "SOLUSDT"),
                              // CryptoPriceRealtime(
                              //   symbol: "BNBUSDT",
                              //   isSelected: _symbol == "BNBUSDT",
                              //   onTap: onSelectSymbol,
                              // ),
                              SizedBox(height: Spacing.small),
                              GestureDetector(
                                onTap: () async {
                                  var result =
                                      await Modal.showBottomSheet<String>(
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

                                  cryptoController.updatePrice(
                                    _symbol,
                                    updatePrice,
                                  );
                                  setState(() {});
                                },
                                behavior: HitTestBehavior.opaque,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: Spacing.medium / 2,
                                  ),
                                  child: Text(
                                    "Watchlist",
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      fontSize: 12,
                                      color: onSurface.withAlpha(100),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // InputNumber(
                              //   controller: priceController,
                              //   label: "Balance (USDT)",
                              // ),
                              // SizedBox(height: Spacing.small),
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
                                ],
                              ),
                              SizedBox(height: Spacing.small),
                              InputNumber(
                                controller: priceController,
                                label: "Entry Price",
                              ),
                              SizedBox(height: Spacing.small),
                              InputNumber(
                                controller: sizeController,
                                label: "Size (USDT)",
                                onChanged: (value) {
                                  featureController.featureInput =
                                      featureController.featureInput.copyWith(
                                        size: double.parse(value),
                                      );
                                },
                              ),
                              SizedBox(height: Spacing.small),
                              InputNumber(
                                // controller: sizeController,
                                label: "Take Profit (USDT)",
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
                                      // Obx(() {
                                      //   final size =
                                      //       featureController.featureInput.size;

                                      //   if (size == 0) return SizedBox();
                                      //   return Text(
                                      //     "≈ ${formatMoney(size).text} USDT",
                                      //     style: TextStyle(
                                      //       fontSize: 12,
                                      //       color: Colors.white,
                                      //       fontWeight: FontWeight.w400,
                                      //     ),
                                      //   );
                                      // }),
                                    ],
                                  ),
                                  onPressed: () {
                                    createOrder(type: TradeType.buy);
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
                                      // Obx(() {
                                      //   final size =
                                      //       featureController.featureInput.size;

                                      //   if (size == 0) return SizedBox();
                                      //   return Text(
                                      //     "≈ ${formatMoney(size).text} USDT",
                                      //     style: TextStyle(
                                      //       fontSize: 12,
                                      //       color: Colors.white,
                                      //       fontWeight: FontWeight.w400,
                                      //     ),
                                      //   );
                                      // }),
                                    ],
                                  ),
                                  onPressed: () {
                                    createOrder(type: TradeType.sell);
                                  },
                                ),
                              ),
                              SizedBox(height: Spacing.medium),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isTest = !isTest;
                                  });
                                },
                                behavior: HitTestBehavior.opaque,
                                child: Row(
                                  spacing: Spacing.xSmall,
                                  children: [
                                    Icon(
                                      isTest
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      size: 14,
                                    ),
                                    Text(
                                      "Test Trade",
                                      style: TextStyle(
                                        fontSize: 12,
                                        // fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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

                  // Container(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: Spacing.medium,
                  //     vertical: Spacing.medium,
                  //   ),
                  //   // margin: EdgeInsets.only(bottom: Spacing.small),
                  //   decoration: BoxDecoration(
                  //     border: Border(
                  //       bottom: BorderSide(color: onSurface.withAlpha(30)),
                  //     ),
                  //   ),
                  //   child: Obx(() {
                  //     return Row(
                  //       spacing: Spacing.medium,
                  //       children: [
                  //         Text(
                  //           "Positions${trades.length > 0 ? " (${trades.length})" : ""}",
                  //           style: TextStyle(
                  //             fontSize: 14,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         ),
                  //         Text(
                  //           "Test Trades",
                  //           style: TextStyle(
                  //             fontSize: 14,
                  //             fontWeight: FontWeight.w600,
                  //             color: onSurface.withAlpha(100),
                  //           ),
                  //         ),
                  //       ],
                  //     );
                  //   }),
                  // ),
                  TradeList(),
                  // Obx(() {
                  //   return ListView.builder(
                  //     shrinkWrap: true,
                  //     physics: NeverScrollableScrollPhysics(),
                  //     itemCount: tradeController.trades.length,
                  //     itemBuilder: (context, index) {
                  //       return TradeItemWidget(
                  //         trade: tradeController.trades[index],
                  //       );
                  //     },
                  //   );
                  // }),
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
    isTest = false,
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
      isTest: isTest,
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
    if (trade.isTest) {
      Get.find<TradeController>().tradesTest.add(trade);
    } else {
      Get.find<TradeController>().trades.add(trade);
    }
  }
}
