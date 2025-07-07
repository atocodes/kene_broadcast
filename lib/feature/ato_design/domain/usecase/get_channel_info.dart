import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';

class GetChannelInfo {
  AtoDesignsChannelRepo repo;
  GetChannelInfo({required this.repo});

  Future<TelegramChannel> call() async {
    try {
      return await repo.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }
}
