import 'package:kene_broadcast/core/common/services/social_media_service.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_event.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SocialMediaBloc extends Bloc<SocialMediaEvent, SocialMediaState> {
  SocialMediaService socialMediaService;

  SocialMediaBloc({required this.socialMediaService})
    : super(SocialMediaInitalState()) {
    on<CreatePostEvent>((
      CreatePostEvent event,
      Emitter<SocialMediaState> emit,
    ) async {
      emit(SocialMediaPostingState(message: "Posting Anouncement Content"));

      try {
        await socialMediaService.post(event.body);
        emit(SocialMediaSuccessState(resoponse: true));
      } catch (e) {
        emit(SocialMediaErrorState(error: e));
      }
    });

    on<UpdateProfileEvent>((
      UpdateProfileEvent event,
      Emitter<SocialMediaState> emit,
    ) async {
      emit(SocialMediaLoadingState(message: "Updating Channel Info"));
      try {
        await socialMediaService.updateProfile(
          SocialPlatform.all,
          event.update,
        );
        var response = await socialMediaService.fetchChannelInfo(
          SocialPlatform.all,
        );
        emit(SocialMediaProfileFetchedState(profiles: response));
      } catch (e) {
        emit(SocialMediaErrorState(error: e));
      }
    });

    on<GetChannelInfoEvent>((
      GetChannelInfoEvent event,
      Emitter<SocialMediaState> emit,
    ) async {
      emit(SocialMediaLoadingState(message: "Fetching Channel Info"));
      try {
        var result = await socialMediaService.fetchChannelInfo(
          SocialPlatform.all,
        );
        emit(SocialMediaProfileFetchedState(profiles: result));
      } catch (e) {
        emit(SocialMediaErrorState(error: e));
      }
    });
  }
}
