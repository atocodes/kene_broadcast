import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/feature/social_media/data/datasource/telegram/telegram_datasource.dart';

class CreateDynamicPost {
  TelegramRepo repo;
  CreateDynamicPost({required this.repo});

  Future<ServerResponseModel> call(DynamicPostBodyModel body) async {
    try {
      return await repo.createDynamicPost(body);
    } catch (e) {
      rethrow;
    }
  }
}
