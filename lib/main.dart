import 'dart:ui';

import 'package:core/core.dart';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:invest_cal/src/app.dart';
import 'package:invest_cal/src/controllers/app.controller.dart';
import 'package:invest_cal/src/controllers/binance.controller.dart';
import 'package:invest_cal/src/controllers/crypto.controller.dart';
import 'package:invest_cal/src/controllers/storage.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/income_log/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/main/feature/feature.dart';
import 'package:invest_cal/src/screens/main/home/dca_calculator.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';

final InAppPurchase _iap = InAppPurchase.instance;

Future<void> initStore() async {
  final bool available = await _iap.isAvailable();
  if (!available) {
    print("IAP không khả dụng trên thiết bị này.");
    return;
  }
}

Future<List<ProductDetails>> getProducts() async {
  final ProductDetailsResponse response = await _iap.queryProductDetails(
    {'premium_1month'}.toSet(),
  );
  return response.productDetails;
}

void buySubscription(ProductDetails product) {
  final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
  _iap.buyNonConsumable(purchaseParam: purchaseParam);
}

void listenToPurchaseUpdates() {
  _iap.purchaseStream.listen((List<PurchaseDetails> purchases) {
    for (var purchase in purchases) {
      if (purchase.status == PurchaseStatus.purchased) {
        print("Mua thành công: ${purchase.productID}");
      } else if (purchase.status == PurchaseStatus.error) {
        print("Lỗi khi mua: ${purchase.error}");
      }
    }
  });
}

final viLocale = Locale('vi');
final enLocale = Locale('en');
final jaLocale = Locale('ja');
final koLocale = Locale('ko');
final thLocale = Locale('th');
final zhLocale = Locale('zh');
final frLocale = Locale('fr');
final deLocale = Locale('de');
final itLocale = Locale('it');
final esLocale = Locale('es');
final ruLocale = Locale('ru');
// final arLocale = Locale('ar');
final nlLocale = Locale('nl');
final idLocale = Locale('id');
final msLocale = Locale('ms');

// Danh sách ngôn ngữ được hỗ trợ
List<Locale> supportedLocales = [
  enLocale,
  viLocale,
  jaLocale,
  koLocale,
  thLocale,
  zhLocale,
  frLocale,
  deLocale,
  itLocale,
  esLocale,
  ruLocale,
  // arLocale,
  nlLocale,
  idLocale,
  msLocale,
];

// Lấy ngôn ngữ hệ thống
Locale defaultLocale = getDefaultLocale(
  supportedLocales: supportedLocales,
  fallbackLocale: enLocale,
);

void main() async {
  Http.setBaseUrl("http://localhost:8080/api");

  Sqlite.setVersion(12);

  await init(
    // firebaseOptions: DefaultFirebaseOptions.currentPlatform,
    tables: [TradeCommandTable],
    // controllers: [
    //   AppController(),
    //   WordController(),
    // ],
  );


  Get.put(AppController());
  // Get.put(DCAController());
  Get.put(CryptoController());
  Get.put(TradeController());
  Get.put(BinanceController());
  Get.put(StorageController());
  Get.put(AccountController());
  // Get.put(WordController());
  // Get.put(CourseController());
  setupApp(
    supportedLocales: supportedLocales,
    fallbackLocale: defaultLocale,
    child: MyApp(),
  );
}


// API Key: 8AU4LmsdXhkIHZcEscxs4T2rDHBqnGFW0suVP9R3IxICUrcJEIl4tPKTgRWR69fi
// Secret Key: GAtCPhdVWPcQ8DviOd1R5reIZsBzMoVYIc8IeorbtJ9iYGk7mca7xbjUL3JL3uGM