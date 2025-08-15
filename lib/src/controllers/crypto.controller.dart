import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:invest_cal/src/utils/number.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

enum CryptoStatus { incre, decre }

class UpdatePriceEvent {
  final double price;
  final String priceText;
  final CryptoStatus status;

  UpdatePriceEvent({
    required this.price,
    required this.priceText,
    required this.status,
  });
}

class CryptoSocket with WidgetsBindingObserver {
  late WebSocketChannel channel;
  late String symbol;
  final RxDouble _price = 0.0.obs;
  final Rx<CryptoStatus> _status = CryptoStatus.incre.obs;
  final Map<Function(UpdatePriceEvent), Function(UpdatePriceEvent)> _events =
      {};
  bool _manuallyClosed = false;

  CryptoSocket({required String symbol}) {
    this.symbol = symbol.toLowerCase();
    WidgetsBinding.instance.addObserver(this);
    connect();
  }

  double get price => _price.value;

  void reconnect() {
    disconnect();
    Future.delayed(Duration(milliseconds: 500), connect);
  }

  void _tryReconnect() async {
    await Future.delayed(Duration(seconds: 3));
    if (!_manuallyClosed) reconnect();
  }

  void listen(Function(UpdatePriceEvent) onData) {
    _events[onData] = onData;
  }

  void removeListener(Function(UpdatePriceEvent) onData) {
    _events.remove(onData);
  }

  void connect() {
    channel = WebSocketChannel.connect(
      Uri.parse("wss://fstream.binance.com/ws/${symbol}@trade"),
    );

    channel.stream.listen(
      (data) {
        final p = double.parse(jsonDecode(data)['p']);

        if (p > _price.value) {
          _status.value = CryptoStatus.incre;
        } else {
          _status.value = CryptoStatus.decre;
        }

        final event = UpdatePriceEvent(
          price: p,
          priceText: formatMoney(p).text,
          status: _status.value,
        );

        if (p == _price.value || p == 0) return;

        _price.value = p;
        _events.forEach((key, value) {
          value(event);
        });
      },
      onError: (e) {
        print('Error: $e');
        _tryReconnect();
      },
      onDone: () {
        print('Disconnected');
        if (!_manuallyClosed) _tryReconnect();
      },
      cancelOnError: true,
    );
  }

  void disconnect() {
    WidgetsBinding.instance.removeObserver(this);
    _manuallyClosed = true;
    channel.sink.close();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      print("App resumed → reconnect websocket");
      reconnect();
    } else if (state == AppLifecycleState.paused) {
      print("App paused → close websocket");
      channel?.sink.close();
    }
  }
}

class CryptoController extends GetxController {
  final _priceText = "".obs;
  // final _status = CryptoStatus.incre.obs;
  final Map<Function(double), Function(double)> _events = {};
  final Map<String, CryptoSocket> _sockets = {};

  String get priceText => _priceText.value;
  // CryptoStatus get status => _status.value;

  set priceText(String value) {
    _priceText.value = value;
  }

  double getPrice(String symbol) {
    return _sockets[symbol]?.price ?? 0;
  }

  void updatePrice(String symbol, Function(UpdatePriceEvent) onData) {
    if (!_sockets.containsKey(symbol)) {
      _sockets[symbol] = CryptoSocket(symbol: symbol);
    }
    ;

    _sockets[symbol]?.listen(onData);
  }

  void removeUpdatePrice(String symbol, Function(UpdatePriceEvent) onData) {
    _sockets[symbol]?.removeListener(onData);
  }

  @override
  void onInit() {
    super.onInit();
  }

  void disconnect() {
    print('Disconnecting...');
  }

  @override
  void onClose() {
    disconnect();
    super.onClose();
  }
}
