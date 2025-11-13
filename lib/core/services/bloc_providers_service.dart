import 'package:ato_designs/core/common/services/telegram_services.dart';
import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/create_anouncement_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/create_dynamic_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/get_channel_info.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/update_channel_info.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
import 'package:ato_designs/feature/settings/data/datasource/settings_datasource.dart';
import 'package:ato_designs/feature/settings/data/repo/settings_repo_impl.dart';
import 'package:ato_designs/feature/settings/domain/usecase/settings_usecase.dart';
import 'package:ato_designs/feature/settings/presentation/bloc/settings_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';

enum DebugMode { release, debug, profile, none }

DebugMode getDebugMode() {
  if (kReleaseMode) {
    return DebugMode.release;
  } else if (kDebugMode) {
    return DebugMode.debug;
  } else if (kProfileMode) {
    return DebugMode.profile;
  }
  return DebugMode.none;
}

List<BlocProvider> blocProvidersInit() {
  AtoDesignsChannelDatasource datasource = AtoDesignsChannelDatasource(
    telegramServices: TelegramServices(),
  );

  return [
    BlocProvider<AtoDesignsChannelBloc>(
      create: (context) => AtoDesignsChannelBloc(
        createDynamicPost: CreateDynamicPost(repo: datasource),
        getChannelInfo: GetChannelInfo(repo: datasource),
        createAnouncemtnPostUsecase: CreateAnouncementPostUsecase(
          repo: datasource,
        ),
        updateChannelInfo: UpdateChannelInfoUsecase(repo: datasource),
      )..add(GetChannelInfoEvent()),
    ),
    BlocProvider<SettingsBloc>(
      create: (context) => SettingsBloc(
        usecase: SettingsUsecase(
          repo: SettingsRepoImpl(dataSource: SettingsDatasource()),
        ),
      ),
    ),
  ];
}
