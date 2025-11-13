import 'dart:convert';
import 'dart:io';

import 'package:ato_designs/core/common/appkeys.dart';
import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:telegram/telegram.dart';
import 'package:http/http.dart' as http;

class TelegramServices {
  String CHATID = AppKeys.CHANNELUSERNAME;
  String TelegramBaseUrl =
      "https://api.telegram.org/bot${AppKeys.TELEGRAMBOTOKEN}";
  String TelegramFileUrl =
      "https://api.telegram.org/file/bot${AppKeys.TELEGRAMBOTOKEN}";

  final Map<String, dynamic> REQUESTBODY = {"chat_id": AppKeys.CHANNELUSERNAME};
  TelegramServices() {
    Telegram.setBotToken(AppKeys.TELEGRAMBOTOKEN);
  }

  Future<TelegramChannel> getChannelInfo() async {
    try {
      var request = await Telegram.getChat(chatId: CHATID);
      request["subscribers"] = await _getChatMemeberCount();
      request["admins"] = await _getChatAdministrators();
      return TelegramChannel.fromJson(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<ServerResponseModel> updateChannelInfo(
    TelegramChannelUpdate body,
  ) async {
    try {
      await Future.any([
        if (body.bio != null && body.bio != body.oldBio) _setChatBio(body.bio!),
        if (body.title != null && body.title != body.oldTitle)
          _setChatTitle(body.title!),
        if (body.imgPath != null) _setChatPhoto(body.imgPath!),
      ]);
      // if (body.bio != null && body.bio != body.oldBio) {
      //   var request = await http.post(
      //     Uri.parse("$TelegramBaseUrl/setChatDescription"),
      //     body: {...REQUESTBODY, "description": body.bio},
      //   );

      //   if (request.statusCode != 200) {
      //     throw Exception(request.body);
      //   }
      // }
      // if (body.imgPath != null) {
      //   var request = http.MultipartRequest(
      //     "POST",
      //     Uri.parse("${TelegramBaseUrl}/setChatPhoto"),
      //   );

      //   request.fields['chat_id'] = CHATID;

      //   request.files.add(
      //     await http.MultipartFile.fromPath("photo", body.imgPath!),
      //   );

      //   var stream = await request.send();
      //   var response = await http.Response.fromStream(stream);

      //   if (response.statusCode != 200) {
      //     throw Exception(response.body);
      //   }
      // }
      // if (body.title != null && body.title != body.oldTitle) {
      //   var request = await http.post(
      //     Uri.parse("$TelegramBaseUrl/setChatTitle"),
      //     body: {...REQUESTBODY, "title": body.title},
      //   );
      //   if (request.statusCode != 200) {
      //     throw Exception(request.body);
      //   }
      // }
      return ServerResponseModel(status: "OK");
    } catch (e) {
      rethrow;
    }
  }

  Future<ServerResponseModel> createDynamicPost(
    DynamicPostBodyModel body,
  ) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("$TelegramBaseUrl/sendMediaGroup"),
      );

      request.fields['chat_id'] = CHATID;

      if (body.img_path.isNotEmpty) {
        request.fields['media'] = await _createMediaRequest(
          mediaPaths: body.img_path,
          request: request,
          mediaCaption: body.toHtml(),
        );
      }
      var stream = await request.send();
      var response = await http.Response.fromStream(stream);
      if (response.statusCode == 200) {
        return ServerResponseModel(status: "OK");
      } else {
        throw Exception(response.body);
      }
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  Future<ServerResponseModel> createAnouncementPost(
    AnouncementPostModel body,
  ) async {
    bool isImgAttaced = body.imgs != null && body.imgs!.length > 0;
    try {
      if (isImgAttaced && body.imgs!.length > 1) {
        var request = http.MultipartRequest(
          "POST",
          Uri.parse("$TelegramBaseUrl/sendMediaGroup"),
        );
        request.fields['chat_id'] = CHATID;
        request.fields['media'] = await _createMediaRequest(
          mediaPaths: body.imgs!,
          request: request,
          mediaCaption: body.toHtml(),
        );

        var stream = await request.send();
        var response = await http.Response.fromStream(stream);

        if (response.statusCode == 200) {
          return ServerResponseModel(status: "OK");
        } else {
          print("ERR HERE");
          throw Exception(response.body);
        }
      } else if (isImgAttaced && body.imgs!.isNotEmpty) {
        print("SINGLE IMG");
        print(body.imgs);
        var request = http.MultipartRequest(
          "POST",
          Uri.parse("$TelegramBaseUrl/sendPhoto"),
        );
        request.fields['chat_id'] = CHATID;
        request.fields['caption'] = body.toHtml();
        request.fields['parse_mode'] = "HTML";

        var img = await http.MultipartFile.fromPath("photo", body.imgs![0]);
        request.files.add(img);

        var stream = await request.send();
        var response = await http.Response.fromStream(stream);

        if (response.statusCode == 200) {
          return ServerResponseModel(status: "OK");
        } else {
          throw Exception(response.body);
        }
      } else if (!isImgAttaced) {
        await Telegram.sendMessage(
          chatId: CHATID,
          text: body.toHtml(),
          parseMode: "HTML",
        );
        return ServerResponseModel(status: "OK");
      } else {
        throw Exception("Unknown error");
      }
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  Future<String> _createMediaRequest({
    required List<String> mediaPaths,
    required http.MultipartRequest request,
    String? mediaCaption,
  }) async {
    // Build media library
    List<Map<String, dynamic>> media = [];

    for (int i = 0; i < mediaPaths.length; i++) {
      bool caption = mediaCaption != null && i == 0;
      String fileName = "photo$i";
      media.add({
        "type": "photo",
        "media": "attach://$fileName",
        if (caption) "caption": mediaCaption,
        if (caption) "parse_mode": "HTML",
      });
      var file = await http.MultipartFile.fromPath(fileName, mediaPaths[i]);
      request.files.add(file);
    }

    return jsonEncode(media);
  }

  Future<List<dynamic>> _getChatAdministrators() async {
    try {
      var request = await http.post(
        Uri.parse("$TelegramBaseUrl/getChatAdministrators"),
        body: REQUESTBODY,
      );
      if (request.statusCode == 200) {
        var res = jsonDecode(request.body)['result'];
        return res;
      } else {
        throw Exception(request.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<int> _getChatMemeberCount() async {
    try {
      var request = await http.post(
        Uri.parse("$TelegramBaseUrl/getChatMemberCount"),
        body: REQUESTBODY,
      );
      if (request.statusCode == 200) {
        return jsonDecode(request.body)['result'];
      } else {
        throw Exception(request.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _setChatBio(String bio) async {
    try {
      var request = await http.post(
        Uri.parse("$TelegramBaseUrl/setChatDescription"),
        body: {...REQUESTBODY, "description": bio},
      );

      if (request.statusCode != 200) {
        throw Exception(request.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _setChatPhoto(String imgPath) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("$TelegramBaseUrl/setChatPhoto"),
      );

      request.fields['chat_id'] = CHATID;

      request.files.add(await http.MultipartFile.fromPath("photo", imgPath));

      var stream = await request.send();
      var response = await http.Response.fromStream(stream);

      if (response.statusCode != 200) {
        throw Exception(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _setChatTitle(String title) async {
    try {
      var request = await http.post(
        Uri.parse("$TelegramBaseUrl/setChatTitle"),
        body: {...REQUESTBODY, "title": title},
      );
      if (request.statusCode != 200) {
        throw Exception(request.body);
      }
    } catch (e) {
      rethrow;
    }
  }
}
