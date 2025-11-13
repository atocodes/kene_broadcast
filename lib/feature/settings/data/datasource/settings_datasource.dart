import 'package:ato_designs/core/common/services/shared_preference_services.dart';
import 'package:ato_designs/feature/settings/data/model/settings.dart';

abstract class SettingsRepo {
  Future<void> setTelegramChannelId(String channelId);
  Future<String?> getTelegramChannelId();
}

class SettingsDatasource implements SettingsRepo {
  @override
  Future<void> setTelegramChannelId(String channelId) async {
    try {
      await SharedPreferenceServices.saveData(
        SettingsModel.telegramChannelKey,
        channelId,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String?> getTelegramChannelId() async {
    try {
      return SharedPreferenceServices.getValue(
        SettingsModel.telegramChannelKey,
      );
    } catch (e) {
      rethrow;
    }
  }
}
