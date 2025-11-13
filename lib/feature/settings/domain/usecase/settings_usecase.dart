import 'package:ato_designs/feature/settings/data/datasource/settings_datasource.dart';

class SettingsUsecase {
  SettingsRepo repo;

  SettingsUsecase({required this.repo});

  Future<void> setTelegramChannelId(String channelId) async {
    try {
      await repo.setTelegramChannelId(channelId);
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> getTelegramChannelId() async {
    try {
      return await repo.getTelegramChannelId();
    } catch (e) {
      rethrow;
    }
  }
}