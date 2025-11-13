import 'package:ato_designs/feature/settings/data/datasource/settings_datasource.dart';

class SettingsRepoImpl implements SettingsRepo {
  SettingsDatasource dataSource;

  SettingsRepoImpl({required this.dataSource});

  @override
  Future<void> setTelegramChannelId(String channelId) async {
    try {
      await dataSource.setTelegramChannelId(channelId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String?> getTelegramChannelId() async {
    try {
      return dataSource.getTelegramChannelId();
    } catch (e) {
      rethrow;
    }
  }
}
