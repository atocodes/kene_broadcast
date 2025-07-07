import 'package:ato_designs/core/common/appkeys.dart';
import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/core/common/services/shared_preference_services.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';
import "dart:io";
import "package:path/path.dart" as path;
import 'package:path_provider/path_provider.dart';
import "package:shared_preferences/shared_preferences.dart";

class UpdateChannelInfoUsecase {
  AtoDesignsChannelRepo repo;
  UpdateChannelInfoUsecase({required this.repo});
  Future<ServerResponseModel> call(TelegramChannelUpdate update) async {
    try {
      ServerResponseModel response = await repo.updateChannelInfo(update);
      // var img = File(update.imgPath as String);
      if (update.imgPath != null) {
        var cacheDir = await getApplicationDocumentsDirectory();
        String fileExtension = update.imgPath!.substring(
          update.imgPath!.lastIndexOf("."),
        );
        var savingPath = path.join(
          cacheDir.path,
          AppKeys.profilePictureName + fileExtension,
        );
        var file = File(savingPath);
        var existingFile = File(update.imgPath!);
        await file.writeAsBytes(await existingFile.readAsBytes());
        await SharedPreferenceServices.saveData(
          AppKeys.cacheProfilePicturePathKey,
          savingPath,
        );
      }
      return response;
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }
}
