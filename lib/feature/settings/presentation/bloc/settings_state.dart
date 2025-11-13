abstract class SettingsState {}

class SettngsInitState extends SettingsState {}

class SettingsLoadingState extends SettingsState {}

class SettingsGetTelegramIdState extends SettingsState {
  String channel_id;
  SettingsGetTelegramIdState({required this.channel_id});
}

class SettingsErrorState extends SettingsState {
  dynamic error;
  SettingsErrorState({this.error});
}

class SettingsSuccessState extends SettingsState {}
