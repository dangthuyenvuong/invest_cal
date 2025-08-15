import 'dart:async';
import 'dart:convert';

import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/controllers/binance.controller.dart';
import 'package:invest_cal/src/controllers/storage.controller.dart';
import 'package:invest_cal/src/models/binance/model.dart';
import 'package:invest_cal/src/utils/number.dart';

class SelectSymbolBottomSheet extends StatefulWidget {
  const SelectSymbolBottomSheet({super.key, this.scrollController});
  final ScrollController? scrollController;

  @override
  State<SelectSymbolBottomSheet> createState() =>
      _SelectSymbolBottomSheetState();
}

class _SelectSymbolBottomSheetState extends State<SelectSymbolBottomSheet> {
  final BinanceController binanceController = Get.find<BinanceController>();
  late _Controller _controller;
  var _prices = <Price24h>[];
  Timer? _timer;
  String search = "";
  List<Price24h> searchResults = [];
  // String selectedFilter = "Yêu thích";

  @override
  void initState() {
    super.initState();
    _controller = Get.put<_Controller>(_Controller());
    _prices = _controller.price;
    updatePrice();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void updatePrice() {
    _controller.getPrice().then((value) {
      _prices = value;
      setState(() {});
    });
  }

  void searchSymbol(String value) {
    setState(() {
      searchResults = _prices
          .where((element) => element.symbol.contains(value))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final primary = Theme.of(context).colorScheme.primary;
    final _items = search.isEmpty ? _prices : searchResults;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Container(
        // padding: EdgeInsets.all(Spacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Spacing.medium,
                vertical: Spacing.small,
              ),
              child: TextField(
                onChanged: (value) {
                  search = value.toUpperCase();
                  searchSymbol(search);
                },
                decoration: InputDecoration(
                  hintText: "Search",
                  // enabledBorder: InputBorder.none,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Spacing.small),
                    borderSide: BorderSide(color: primary),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Spacing.small),
                    borderSide: BorderSide(color: onSurface.withAlpha(30)),
                  ),
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: onSurface.withAlpha(100),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Spacing.medium,
                    vertical: Spacing.small,
                  ),
                ),
              ),
            ),
            // SizedBox(height: Spacing.medium),
            // Container(
            //   width: double.infinity,
            //   padding: EdgeInsets.symmetric(vertical: Spacing.small),
            //   decoration: BoxDecoration(
            //     border: Border(
            //       bottom: BorderSide(color: onSurface.withAlpha(30)),
            //     ),
            //   ),
            //   child: SingleChildScrollView(
            //     scrollDirection: Axis.horizontal,
            //     padding: EdgeInsets.only(
            //       left: Spacing.medium,
            //       right: Spacing.medium,
            //     ),
            //     child: Row(
            //       spacing: Spacing.small,
            //       mainAxisAlignment: MainAxisAlignment.start,
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         _FilterItem(
            //           isSelected: selectedFilter == "Yêu thích",
            //           title: "Yêu thích",
            //           onTap: () {
            //             setState(() {
            //               selectedFilter = "Yêu thích";
            //             });
            //           },
            //         ),
            //         _FilterItem(
            //           isSelected: selectedFilter == "Vĩnh cửu",
            //           title: "Vĩnh cửu",
            //           onTap: () {
            //             setState(() {
            //               selectedFilter = "Vĩnh cửu";
            //             });
            //           },
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            SizedBox(height: Spacing.medium),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(
                  left: Spacing.xSmall,
                  right: Spacing.medium,
                  bottom: Spacing.small,
                ),
                controller: widget.scrollController,
                shrinkWrap: true,
                itemCount: _items.length,
                itemExtent: 60,
                itemBuilder: (context, index) {
                  // final _symbol = _items[index].symbol;
                  // final lastPrice = _prices[_symbol]?.lastPrice ?? 0;
                  // final priceChangePercent =
                  //     _prices[_symbol]?.priceChangePercent ?? 0;
                  // final isFavorite = _prices[_symbol]?.isFavorite ?? false;

                  return _SelectItem(
                    key: ValueKey(_items[index].symbol),
                    price: _items[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectItem extends StatefulWidget {
  const _SelectItem({super.key, required this.price});

  final Price24h price;

  @override
  State<_SelectItem> createState() => _SelectItemState();
}

class _SelectItemState extends State<_SelectItem> {
  bool isFavorite = false;
  final controller = Get.find<_Controller>();

  @override
  void initState() {
    super.initState();
    isFavorite = widget.price.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: () {
        Get.back(result: widget.price.symbol);
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        // padding: EdgeInsets.symmetric(
        //   horizontal: Spacing.medium,
        //   vertical: Spacing.small,
        // ),
        child: Row(
          children: [
            SIconButton(
              onTap: () {
                setState(() {
                  isFavorite = !isFavorite;
                });
                controller.toggleFavorite(widget.price);
              },
              child: Icon(
                isFavorite ? Icons.star : Icons.star_outline,
                color: isFavorite ? Colors.deepOrange : null,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xSmall,
                children: [
                  Row(
                    spacing: Spacing.small,
                    children: [
                      Text(
                        widget.price.symbol,
                        style: TextStyle(
                          fontSize: 14,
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
                      //     borderRadius: BorderRadius.circular(
                      //       Spacing.xSmall,
                      //     ),
                      //   ),
                      //   child: Text(
                      //     "Vĩnh cửu",
                      //     style: TextStyle(fontSize: 11),
                      //   ),
                      // ),
                    ],
                  ),
                  // Text(
                  //   "KL 23,10B USDT",
                  //   style: TextStyle(
                  //     fontSize: 12,
                  //     color: onSurface.withAlpha(100),
                  //   ),
                  // ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: Spacing.xSmall,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formatMoney(widget.price.lastPrice).text,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${widget.price.priceChangePercent.toStringAsFixed(2)}%",
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.price.priceChangePercent == 0
                        ? onSurface
                        : widget.price.priceChangePercent > 0
                        ? Constants.green
                        : Constants.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterItem extends StatelessWidget {
  const _FilterItem({
    super.key,
    required this.isSelected,
    required this.title,
    required this.onTap,
  });
  final bool isSelected;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: isSelected ? onSurface : onSurface.withAlpha(100),
              ),
            ),
          ),
          if (isSelected)
            Positioned.fill(
              bottom: -10,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: 20,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.deepOrange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// class _Res {
//   final String symbol;
//   final double price;

//   _Res({required this.symbol, required this.price});
// }

class _Controller extends GetxController {
  final RxList<Price24h> _price = <Price24h>[].obs;
  // final RxMap<String, bool> _favorite = <String, bool>{}.obs;
  // Timer? _timer;

  List<Price24h> get price => _price;

  @override
  void onInit() {
    super.onInit();

    // try {
    //   final temp =
    //       (StorageService.get<Map<String, dynamic>>("symbol_favorite") ?? {})
    //           .map((key, value) => MapEntry(key, value is bool));
    //   _favorite.value = temp;
    // } catch (e) {
    //   print(e);
    //   _favorite.value = {};
    // }

    // ever(_favorite, (value) {
    //   StorageService.set("symbol_favorite", value);
    // });
  }

  Future<List<Price24h>> getPrice() async {
    final res = await Http.get('https://fapi.binance.com/fapi/v1/ticker/24hr');
    final _price24h = (res as List)
        .map<Price24h>((e) => Price24h.fromJson(e))
        .toList();

    final BinanceController binanceController = Get.find<BinanceController>();

    final exchangeInfo = binanceController.exhangeInfo;

    final temp = <String, Price24h>{};
    final favorite = Get.find<StorageController>().symbolFavorite;

    for (var item in _price24h) {
      if (favorite.containsKey(item.symbol)) {
        item.isFavorite = true;
      }
      temp[item.symbol] = item;
    }

    _price.clear();

    for (var item in exchangeInfo) {
      if (temp.containsKey(item.symbol)) {
        _price.add(temp[item.symbol]!);
      }
    }

    // final indexed = _price
    //     .asMap()
    //     .entries
    //     .toList(); // List<MapEntry<int, Price>>

    final indexed = _price.asMap().entries.toList();
    indexed.sort((a, b) {
      final aFav = a.value.isFavorite;
      final bFav = b.value.isFavorite;

      if (aFav && !bFav) {
        return -1;
      }

      if (!aFav && bFav) {
        return 1;
      }

      return a.key.compareTo(b.key);
    });
    _price.value = indexed.map((e) => e.value).toList();

    return _price;
  }

  void toggleFavorite(Price24h price24h) {
    Get.find<StorageController>().toggleFavorite(price24h.symbol);
    price24h.isFavorite = !price24h.isFavorite;
    _price.refresh();
    update();
  }

  // void startUpdatePrice() {
  //   _timer?.cancel();
  //   _timer = Timer.periodic(Duration(seconds: 1), (timer) {
  //     getPrice();
  //   });
  // }

  // void stopUpdatePrice() {
  //   _timer?.cancel();
  // }
}
