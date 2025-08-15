import 'dart:math';

import 'package:core/core.dart';
import 'package:invest_cal/src/models/user/model.dart';
import 'package:invest_cal/src/services/user.service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AppController extends GetxController {
  bool isShowGuide = GetStorage().read('isShowGuide') ?? true;
  final userSetting = Rx<UserSetting?>(null);
  final _isShowBalance = false.obs;

  bool get isShowBalance => _isShowBalance.value;

  set isShowBalance(bool value) {
    _isShowBalance.value = value;
  }

  UserSetting? get setting => userSetting.value;

  set setting(UserSetting? value) {
    userSetting.value = value;
    StorageService.set('setting', value);
  }

  @override
  void onInit() {
    super.onInit();
    loadSetting();
    isShowBalance = GetStorage().read('isShowBalance') ?? false;
    ever(_isShowBalance, (value) {
      StorageService.set('isShowBalance', value);
    });
  }

  void loadSetting() async {
    final setting = StorageService.get('setting');
    if (setting != null) {
      this.setting = UserSetting.fromJson(setting);
    }
  }

  void setShowGuide(bool value) {
    StorageService.set('isShowGuide', value);
    isShowGuide = value;
    update();
  }

  Future<void> getUserSetting() async {
    userSetting.value = await UserSettingService.getSetting();
  }

  Future<void> updateUserSetting(UserSetting setting) async {
    await UserSettingService.updateSetting(setting);
    getUserSetting();
  }

  Future<LoginResponse> fakeLogin() async {
    final authController = Get.find<AuthController>();
    final userController = Get.find<UserController>();
    final response = await UserSettingService.fakeLogin();
    authController.token = response.token;
    userController.user = response.user;

    return response;
  }

  Future<void> updateStreak() async {
    await UserSettingService.updateStreak();
    getUserSetting();
  }
}
