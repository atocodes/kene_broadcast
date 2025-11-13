import 'package:kene_broadcast/feature/social_media/data/repo/telegram_repo_impl.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_profile.dart';

class SocialMediaService {
  final TelegramRepoImpl telegramRepo;

  SocialMediaService({required this.telegramRepo});

  Future<void> post( SocialPost post) async {
    try {
      switch (post.platform) {
        case SocialPlatform.telegram:
          await telegramRepo.createPost(post);
        case SocialPlatform.instagram:
          throw UnimplementedError();
        case SocialPlatform.tiktok:
          throw UnimplementedError();
        case SocialPlatform.twitter:
          throw UnimplementedError();
        case SocialPlatform.all:
          await Future.any([telegramRepo.createPost(post)]);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile(SocialPlatform platform, SocialProfile profile) async {
    try {
      switch (platform) {
        case SocialPlatform.telegram:
          await telegramRepo.updateProfile(profile);
        case SocialPlatform.instagram:
          throw UnimplementedError();
        case SocialPlatform.tiktok:
          throw UnimplementedError();
        case SocialPlatform.twitter:
          throw UnimplementedError();
        case SocialPlatform.all:
          await Future.any([telegramRepo.updateProfile(profile)]);
      }
    } catch (e) {
      rethrow;
    }
  }


  Future<List<dynamic>> fetchChannelInfo(SocialPlatform platform) async {
    try {
      switch (platform) {
        case SocialPlatform.telegram:
          return [await telegramRepo.featchChannelInfo()];
        case SocialPlatform.instagram:
          throw UnimplementedError();
        case SocialPlatform.tiktok:
          throw UnimplementedError();
        case SocialPlatform.twitter:
          throw UnimplementedError();
        case SocialPlatform.all:
          return [
            await Future.any([telegramRepo.featchChannelInfo()]),
          ];
      }
    } catch (e) {
      rethrow;
    }
  }
}
