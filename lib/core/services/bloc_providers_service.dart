import 'package:ato_designs/core/common/services/social_media_service.dart';
import 'package:ato_designs/feature/social_media/data/datasource/telegram/telegram_datasource.dart';
import 'package:ato_designs/feature/social_media/data/repo/telegram_repo_impl.dart';
import 'package:ato_designs/feature/social_media/domain/usecase/create_anouncement_post.dart';
import 'package:ato_designs/feature/social_media/domain/usecase/create_dynamic_post.dart';
import 'package:ato_designs/feature/social_media/domain/usecase/fetch_channel_info.dart';
import 'package:ato_designs/feature/social_media/domain/usecase/update_channel_info.dart';
import 'package:ato_designs/feature/social_media/presentation/bloc/social_media_bloc.dart';
import 'package:ato_designs/feature/social_media/presentation/bloc/social_media_event.dart';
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
  TelegramDatasource datasource = TelegramDatasource();

  return [
    BlocProvider<SocialMediaBloc>(
      create: (context) => SocialMediaBloc(
        socialMediaService: SocialMediaService(
          telegramRepo: TelegramRepoImpl(
            remoteDataSource: TelegramDatasource(),
          ),
        ),
      )..add(GetChannelInfoEvent()),
    ),
  ];
}
