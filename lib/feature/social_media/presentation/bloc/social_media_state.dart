import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/models/server_response_model.dart';
import 'package:ato_designs/feature/social_media/domain/entities/social_profile.dart';

abstract class SocialMediaState {}

class SocialMediaInitalState extends SocialMediaState {}

class SocialMediaLoadingState extends SocialMediaState {
  String? message;
  SocialMediaLoadingState({this.message});
}

class SocialMediaSuccessState extends SocialMediaState {
  bool? resoponse;
  SocialMediaSuccessState({this.resoponse});
}

class SocialMediaErrorState extends SocialMediaState {
  Object? error;
  SocialMediaErrorState({this.error});
}

class SocialMediaProfileFetchedState
    extends SocialMediaState {
  List<dynamic> profiles;
  SocialMediaProfileFetchedState({required this.profiles});
}
