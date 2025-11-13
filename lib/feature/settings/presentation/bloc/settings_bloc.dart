import 'package:ato_designs/feature/settings/domain/usecase/settings_usecase.dart';
import 'package:ato_designs/feature/settings/presentation/bloc/settings_event.dart';
import 'package:ato_designs/feature/settings/presentation/bloc/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsUsecase usecase;
  SettingsBloc({required this.usecase}) : super(SettngsInitState()) {
    on<SetTelegramChannelIdEvent>((
      SetTelegramChannelIdEvent event,
      Emitter<SettingsState> emit,
    ) async {
      emit(SettingsLoadingState());
      try {
        await usecase.setTelegramChannelId(event.channel_id);
        emit(SettingsSuccessState());
      } catch (e) {
        emit(SettingsErrorState(error: e));
      }
    });

    on<GetChannelIdEvent>((
      GetChannelIdEvent event,
      Emitter<SettingsState> emit,
    ) async {
      emit(SettingsLoadingState());
      try {
        String? channelId = await usecase.getTelegramChannelId();
        channelId == null
            ? emit(SettingsErrorState(error: "Channel id is null"))
            : emit(SettingsGetTelegramIdState(channel_id: channelId));
      } catch (e) {
        emit(SettingsErrorState(error: e));
      }
    });
  }
}
