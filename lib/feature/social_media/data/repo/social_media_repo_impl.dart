import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';

abstract class SocialMediaRepoImpl<R,P> {
  Future<void> createPost(SocialPost post);
  Future<void> updateProfile(R profile);
  Future<P> featchChannelInfo();
}
