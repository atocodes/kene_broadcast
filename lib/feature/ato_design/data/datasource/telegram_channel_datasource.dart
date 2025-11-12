import "dart:convert";

import "package:ato_designs/core/common/appkeys.dart";
import "package:ato_designs/core/common/entity/telegram_channel.dart";
import "package:ato_designs/core/common/models/server_response_model.dart";
import "package:ato_designs/core/common/services/telegram_services.dart";
import "package:ato_designs/core/request_models/DynamicPostBodyModel.dart";
import "package:ato_designs/core/request_models/anouncement_post_model.dart";
import "package:ato_designs/core/services/bloc_providers_service.dart";
import "package:http/http.dart" as http;

abstract class AtoDesignsChannelRepo {
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel postModel,
  );
  Future<ServerResponseModel> updateChannelInfo(TelegramChannelUpdate body);
  Future<ServerResponseModel> createDynamicPost(DynamicPostBodyModel body);
  Future<TelegramChannel> getChannelInfo();
}

class AtoDesignsChannelDatasource implements AtoDesignsChannelRepo {
  final TelegramServices _telegramServices = TelegramServices();
  AtoDesignsChannelDatasource();

  @override
  Future<TelegramChannel> getChannelInfo() async {
    try {
      return await _telegramServices.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }

  Future<ServerResponseModel> updateChannelInfo(
    TelegramChannelUpdate body,
  ) async {
    try {
      return _telegramServices.updateChannelInfo(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createDynamicPost(
    DynamicPostBodyModel body,
  ) async {
    try {
      return await _telegramServices.createDynamicPost(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel body,
  ) async {
    try {
      return _telegramServices.createAnouncementPost(body);
    } catch (e) {
      rethrow;
    }
  }
}
