import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';

class CreateDynamicPost {
  AtoDesignsChannelRepo repo;
  CreateDynamicPost({required this.repo});

  Future<ServerResponseModel> call(DynamicPostBodyModel body) async {
    try {
      return await repo.createDynamicPost(body);
    } catch (e) {
      rethrow;
    }
  }
}
