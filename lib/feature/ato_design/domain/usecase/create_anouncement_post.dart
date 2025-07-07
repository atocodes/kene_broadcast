import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';

class CreateAnouncementPostUsecase {
  AtoDesignsChannelRepo repo;
  CreateAnouncementPostUsecase({required this.repo});

  Future<ServerResponseModel> call(AnouncementPostModel postModel) async {
    try {
      return await repo.createAnouncementPost(postModel);
    } catch (e) {
      rethrow;
    }
  }
}
