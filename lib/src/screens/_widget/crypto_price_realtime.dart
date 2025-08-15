import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/controllers/crypto.controller.dart';

class CryptoPriceRealtime extends StatefulWidget {
  const CryptoPriceRealtime({
    super.key,
    required this.symbol,
    this.isSelected = false,
    this.onTap,
  });
  final String symbol;
  final bool isSelected;
  final Function(String)? onTap;

  @override
  State<CryptoPriceRealtime> createState() => _CryptoPriceRealtimeState();
}

class _CryptoPriceRealtimeState extends State<CryptoPriceRealtime> {
  final cryptoController = Get.find<CryptoController>();
  UpdatePriceEvent? priceEvent;

  void updatePrice(UpdatePriceEvent event) {
    setState(() {
      priceEvent = event;
    });
  }

  @override
  void initState() {
    super.initState();
    cryptoController.updatePrice(widget.symbol, updatePrice);
  }

  @override
  void dispose() {
    cryptoController.removeUpdatePrice(widget.symbol, updatePrice);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final priceText = priceEvent != null
        ? (priceEvent!.price < 10
              ? priceEvent!.price.toStringAsFixed(5)
              : priceEvent!.priceText)
        : "";

    return GestureDetector(
      onTap: () => widget.onTap?.call(widget.symbol),
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: widget.isSelected ? onSurface.withAlpha(30) : null,
          borderRadius: BorderRadius.circular(Spacing.small),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.medium / 2,
          vertical: Spacing.xSmall,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.symbol,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Container(
              width: 150,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        priceText,
                        style: TextStyle(
                          fontSize: 18,
                          color: priceEvent?.status == CryptoStatus.incre
                              ? Constants.green
                              : priceEvent?.status == CryptoStatus.decre
                              ? Constants.red
                              : onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // if (priceEvent?.status == CryptoStatus.incre)
                      //   Icon(
                      //     CupertinoIcons.arrow_up,
                      //     size: 20,
                      //     color: Constants.green,
                      //     fontWeight: FontWeight.bold,
                      //   ),
                      // if (priceEvent?.status == CryptoStatus.decre)
                      //   Icon(
                      //     CupertinoIcons.arrow_down,
                      //     size: 20,
                      //     color: Constants.red,
                      //     fontWeight: FontWeight.bold,
                      //   ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
