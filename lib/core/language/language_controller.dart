import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  static const _storageKey = 'app_language';
  final GetStorage _box = GetStorage();

  final RxString lang = 'en'.obs;

  bool get isBn => lang.value == 'bn';

  @override
  void onInit() {
    super.onInit();
    final saved = _box.read<String>(_storageKey);
    if (saved == 'bn' || saved == 'en') {
      lang.value = saved!;
    }
  }

  void toggle() {
    lang.value = isBn ? 'en' : 'bn';
    _box.write(_storageKey, lang.value);
  }

  String pick(String en, String? bn) {
    if (isBn && bn != null && bn.trim().isNotEmpty) return bn.trim();
    return en;
  }

  static LanguageController get to {
    if (Get.isRegistered<LanguageController>()) {
      return Get.find<LanguageController>();
    }
    return Get.put<LanguageController>(LanguageController(), permanent: true);
  }
}
