import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/feature/social_media/domain/entities/social_post.dart';
import 'package:ato_designs/feature/social_media/domain/entities/social_profile.dart';
import 'package:ato_designs/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/request_models/anouncement_post_model.dart';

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
