import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_profile.dart';

abstract class SocialMediaEvent {}

class GetChannelInfoEvent extends SocialMediaEvent {}

class CreatePostEvent extends SocialMediaEvent {
  SocialPost body;
  CreatePostEvent({required this.body});
}

class UpdateProfileEvent extends SocialMediaEvent {
  SocialProfile update;
  UpdateProfileEvent({required this.update});
}
