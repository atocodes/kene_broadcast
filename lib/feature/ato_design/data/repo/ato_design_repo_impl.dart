import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';

class AtoDesignRepoImpl implements AtoDesignsChannelRepo {
  AtoDesignsChannelDatasource remoteDataSource;

  AtoDesignRepoImpl({required this.remoteDataSource});
  @override
  Future<TelegramChannel> getChannelInfo() async {
    try {
      return await remoteDataSource.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> updateChannelInfo(
    TelegramChannelUpdate body,
  ) async {
    try {
      return await remoteDataSource.updateChannelInfo(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createDynamicPost(
    DynamicPostBodyModel body,
  ) async {
    try {
      return remoteDataSource.createDynamicPost(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel postModel,
  ) async {
    try {
      return remoteDataSource.createAnouncementPost(postModel);
    } catch (e) {
      rethrow;
    }
  }
}
