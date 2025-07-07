import "dart:convert";

import "package:ato_designs/core/common/appkeys.dart";
import "package:ato_designs/core/common/entity/telegram_channel.dart";
import "package:ato_designs/core/common/models/server_response_model.dart";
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
  AtoDesignsChannelDatasource();

  @override
  Future<TelegramChannel> getChannelInfo() async {
    try {
      var request = await http.get(
        Uri.parse("${AppKeys.baseUrl}/telegram/"),
        headers: AppKeys.headers,
      );

      if (request.statusCode == 200) {
        return TelegramChannel.fromJson(json.decode(request.body));
      } else {
        throw Exception("Error Getting Channel Info ${request.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ServerResponseModel> updateChannelInfo(
    TelegramChannelUpdate body,
  ) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("${AppKeys.baseUrl}/telegram/update_channel_info"),
      );

      if (body.imgPath != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "profile_picture",
            body.imgPath as String,
          ),
        );
      }

      request.fields['data'] = jsonEncode(body.toJson());
      request.headers.addAll(AppKeys.authorization);

      var stream = await request.send();
      var response = await http.Response.fromStream(stream);
      if (response.statusCode == 200) {
        return ServerResponseModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception(response.body.toString());
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createDynamicPost(
    DynamicPostBodyModel body,
  ) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("${AppKeys.baseUrl}/telegram/postdesign"),
      );

      for (var imgPath in body.img_path) {
        var multipartfile = await http.MultipartFile.fromPath("files", imgPath);
        request.files.add(multipartfile);
      }
      request.fields['data'] = jsonEncode(body.toMap());
      request.headers.addAll(AppKeys.authorization);
      var stream = await request.send();
      var response = await http.Response.fromStream(stream);

      if (response.statusCode == 200) {
        return ServerResponseModel.fromJson(json.decode(response.body));
      } else {
        throw Exception(response.body.toString());
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel body,
  ) async {
    try {
      Uri url = Uri.parse(
        "${AppKeys.baseUrl}/telegram/create_anouncement_post",
      );

      http.MultipartRequest request = http.MultipartRequest("POST", url);
      if (body.imgs != null) {
        for (String img_path in body.imgs!) {
          var file = await http.MultipartFile.fromPath("imgs", img_path);
          request.files.add(file);
        }
      }
      request.fields['post_data'] = jsonEncode(body.toJson());
      request.headers.addAll(AppKeys.headers);
      request.headers.addAll(AppKeys.multipartContentType);

      var stream = await request.send();
      var response = await http.Response.fromStream(stream);

      if (response.statusCode == 200) {
        return ServerResponseModel.fromJson(json.decode(response.body));
      } else {
        throw Exception(
          "Error creating anouncement post, ServerCode = ${response.statusCode}\nError = ${response.body}",
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
