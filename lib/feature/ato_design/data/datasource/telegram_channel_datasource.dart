import "package:ato_designs/core/common/entity/telegram_channel.dart";
import "package:ato_designs/core/common/models/server_response_model.dart";
import "package:ato_designs/core/common/services/telegram_services.dart";
import "package:ato_designs/core/request_models/DynamicPostBodyModel.dart";
import "package:ato_designs/core/request_models/anouncement_post_model.dart";

abstract class AtoDesignsChannelRepo {
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel postModel,
  );
  Future<ServerResponseModel> updateChannelInfo(TelegramChannelUpdate body);
  Future<ServerResponseModel> createDynamicPost(DynamicPostBodyModel body);
  Future<TelegramChannel> getChannelInfo();
}

class AtoDesignsChannelDatasource implements AtoDesignsChannelRepo {
  // String chatId;
  TelegramServices telegramServices;
  AtoDesignsChannelDatasource({required this.telegramServices});
  // final TelegramServices telegramServices = TelegramServices(CHATID: );

  @override
  Future<TelegramChannel> getChannelInfo() async {
    try {
      return await telegramServices.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }

  Future<ServerResponseModel> updateChannelInfo(
    TelegramChannelUpdate body,
  ) async {
    try {
      return telegramServices.updateChannelInfo(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createDynamicPost(
    DynamicPostBodyModel body,
  ) async {
    try {
      return await telegramServices.createDynamicPost(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel body,
  ) async {
    try {
      return telegramServices.createAnouncementPost(body);
    } catch (e) {
      rethrow;
    }
  }
}
