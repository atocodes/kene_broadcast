import 'package:kene_broadcast/core/common/models/server_response_model.dart';
import 'package:kene_broadcast/request_models/anouncement_post_model.dart';
import 'package:kene_broadcast/feature/social_media/data/datasource/telegram/telegram_datasource.dart';

class CreateAnouncementPostUsecase {
  TelegramRepo repo;
  CreateAnouncementPostUsecase({required this.repo});

  Future<ServerResponseModel> call(AnouncementPostModel postModel) async {
    try {
      return await repo.createAnouncementPost(postModel);
    } catch (e) {
      rethrow;
    }
  }
}
