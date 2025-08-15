import 'package:core/core.dart';
import 'package:invest_cal/src/models/model/model.dart';

var defaultCompoundInterestModel = CompoundInterestModel(
  capital: 100,
  interest: 1.01,
  days: 100,
  startDate: DateTime.now(),
);

class StorageController extends GetxController {
  final RxMap<String, bool> _symbolFavorite = {'BTCUSDT': true}.obs;
  final Rx<String> _selectedSymbol = 'BTCUSDT'.obs;
  final Rx<CompoundInterestModel> _compoundInterestModel =
      defaultCompoundInterestModel.obs;

  String get selectedSymbol => _selectedSymbol.value;

  Map<String, bool> get symbolFavorite => _symbolFavorite;

  CompoundInterestModel get compoundInterestModel =>
      _compoundInterestModel.value;

  set compoundInterestModel(CompoundInterestModel model) {
    _compoundInterestModel.value = model;
  }

  @override
  void onInit() {
    super.onInit();
    // getFavoriteSymbols();
    // getSelectedSymbol();
    // getCompoundInterestModel();

    StorageService.controller<CompoundInterestModel, Rx<CompoundInterestModel>>(
      key: 'compound_interest_model',
      value: _compoundInterestModel,
      toJson: (value) => value.toJson(),
      fromJson: (value) => CompoundInterestModel.fromJson(value),
    );

    StorageService.controller<String, Rx<String>>(
      key: 'selected_symbol',
      value: _selectedSymbol,
    );

    StorageService.controller<Map<String, bool>, RxMap<String, bool>>(
      key: 'symbol_favorite',
      value: _symbolFavorite,
      fromJson: (value) {
        return (value as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value is bool),
        );
      },
    );

    // ever(_compoundInterestModel, (value) {
    //   StorageService.set("compound_interest_model", value.toJson());
    // });

    // ever(_selectedSymbol, (value) {
    //   StorageService.set("selected_symbol", value);
    // });

    // ever(_symbolFavorite, (value) {
    //   StorageService.set("symbol_favorite", value);
    // });
  }

  // void getSelectedSymbol() {
  //   try {
  //     _selectedSymbol.value =
  //         StorageService.get<String>("selected_symbol") ?? "BTCUSDT";
  //   } catch (e) {}
  // }

  // void getFavoriteSymbols() {
  //   try {
  //     _symbolFavorite.value =
  //         (StorageService.get<Map<String, dynamic>>("symbol_favorite") ??
  //                 {"BTCUSDT": true})
  //             .map((key, value) => MapEntry(key, value is bool));
  //   } catch (e) {}
  // }

  // void getCompoundInterestModel() {
  //   try {
  //     final data = StorageService.get("compound_interest_model");

  //     if (data != null) {
  //       _compoundInterestModel.value = CompoundInterestModel.fromJson(data);
  //     }
  //   } catch (e) {}
  // }

  void setSelectedSymbol(String symbol) {
    _selectedSymbol.value = symbol;
  }

  void toggleFavorite(String symbol) {
    if (_symbolFavorite.containsKey(symbol)) {
      _symbolFavorite.remove(symbol);
    } else {
      _symbolFavorite[symbol] = true;
    }
  }
}
