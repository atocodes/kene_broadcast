import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/request_models/anouncement_post_model.dart';
import 'package:ato_designs/feature/social_media/data/datasource/telegram/telegram_datasource.dart';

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
