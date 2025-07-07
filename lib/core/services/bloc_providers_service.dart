import 'package:ato_designs/feature/ato_design/data/datasource/telegram_channel_datasource.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/create_anouncement_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/create_dynamic_post.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/get_channel_info.dart';
import 'package:ato_designs/feature/ato_design/domain/usecase/update_channel_info.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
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
  AtoDesignsChannelDatasource datasource = AtoDesignsChannelDatasource();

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
  ];
}
