import 'package:ato_designs/feature/ato_design/domain/usecase/create_anouncement_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/create_dynamic_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/get_channel_info.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/update_channel_info.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AtoDesignsChannelBloc
    extends Bloc<AtoDesignsChannelEvent, AtoDesignsChannelState> {
  CreateDynamicPost createDynamicPost;
  CreateAnouncementPostUsecase createAnouncemtnPostUsecase;
  GetChannelInfo getChannelInfo;
  UpdateChannelInfoUsecase updateChannelInfo;

  AtoDesignsChannelBloc({
    required this.createDynamicPost,
    required this.getChannelInfo,
    required this.createAnouncemtnPostUsecase,
    required this.updateChannelInfo,
  }) : super(AtoDesignsInitalState()) {
    on<CreateAnouncemtnPostEvent>((
      CreateAnouncemtnPostEvent event,
      Emitter<AtoDesignsChannelState> emit,
    ) async {
      emit(
        AtoDesignsPostingAnouncementState(
          message: "Posting Anouncement Content",
        ),
      );

      try {
        var response = await createAnouncemtnPostUsecase(event.body);
        emit(AtoDesignsPostingSuccessState(resoponse: response));
      } catch (e) {
        emit(AtoDesignsChannelErrorState(error: e));
      }
    });

    on<UpdateChannelInfoEvent>((
      UpdateChannelInfoEvent event,
      Emitter<AtoDesignsChannelState> emit,
    ) async {
      emit(AtoDesignsUpdatingChannelInfo(content: "Updating Channel Info"));
      try {
        await updateChannelInfo(event.update);
        var response = await getChannelInfo();
        emit(
          AtoDesignsChannelInfoFetchedSuccessfulyState(
            telegramChannel: response,
          ),
        );
      } catch (e) {
        emit(AtoDesignsChannelErrorState(error: e));
      }
    });

    on<CreateDynamicPostEvent>((
      CreateDynamicPostEvent event,
      Emitter<AtoDesignsChannelState> emit,
    ) async {
      emit(AtoDesignsPostingDesignState(message: "Posting Design"));
      try {
        var response = await createDynamicPost(event.body);
        emit(AtoDesignsPostingSuccessState(resoponse: response));
      } catch (e) {
        emit(AtoDesignsChannelErrorState(error: e));
      }
    });

    on<GetChannelInfoEvent>((
      GetChannelInfoEvent event,
      Emitter<AtoDesignsChannelState> emit,
    ) async {
      emit(AtoDesignsLoadingState(content: "Fetching Channel Info"));
      try {
        var result = await getChannelInfo();
        emit(
          AtoDesignsChannelInfoFetchedSuccessfulyState(telegramChannel: result),
        );
      } catch (e) {
        emit(AtoDesignsChannelErrorState(error: e));
      }
    });
  }
}
