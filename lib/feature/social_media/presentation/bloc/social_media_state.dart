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

class SocialMediaPostingState extends SocialMediaState{
  String? message;
  SocialMediaPostingState({this.message});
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
