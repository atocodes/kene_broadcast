import 'package:kene_broadcast/core/common/entity/telegram_channel.dart';
import 'package:kene_broadcast/feature/social_media/data/datasource/telegram/telegram_datasource.dart';

class FetchChannelInfo {
  TelegramRepo repo;
  FetchChannelInfo({required this.repo});

  Future<TelegramChannel> call() async {
    try {
      return await repo.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }
}
