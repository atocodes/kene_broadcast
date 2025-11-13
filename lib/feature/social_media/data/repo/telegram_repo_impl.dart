import 'package:kene_broadcast/core/common/entity/telegram_channel.dart';
import 'package:kene_broadcast/feature/social_media/data/repo/social_media_repo_impl.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_profile.dart';
import 'package:kene_broadcast/request_models/DynamicPostBodyModel.dart';
import 'package:kene_broadcast/request_models/anouncement_post_model.dart';
import 'package:kene_broadcast/feature/social_media/data/datasource/telegram/telegram_datasource.dart';

class TelegramRepoImpl
    implements SocialMediaRepoImpl<SocialProfile, TelegramChannel> {
  TelegramDatasource remoteDataSource;

  TelegramRepoImpl({required this.remoteDataSource});
  
  @override
  Future<TelegramChannel> featchChannelInfo() async {
    try {
      return await remoteDataSource.getChannelInfo();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateProfile(SocialProfile body) async {
    try {
      await remoteDataSource.updateChannelInfo(body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createPost(SocialPost body) async {
    try {
      if (body.content is DynamicPostBodyModel) {
        await remoteDataSource.createDynamicPost(
          body.content as DynamicPostBodyModel,
        );
      } else if (body.content is AnouncementPostModel) {
        await remoteDataSource.createAnouncementPost(
          body.content as AnouncementPostModel,
        );
      } else {
        throw Exception("Unknown post model :${body.content.toString()}");
      }
    } catch (e) {
      rethrow;
    }
  }

  
}
