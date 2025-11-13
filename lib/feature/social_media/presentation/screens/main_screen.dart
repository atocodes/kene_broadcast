import 'dart:io';

import 'package:kene_broadcast/core/common/appConsts.dart';
import 'package:kene_broadcast/core/common/entity/telegram_channel.dart';
import 'package:kene_broadcast/core/common/services/shared_preference_services.dart';
import 'package:kene_broadcast/core/services/notification_service.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_bloc.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_event.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_state.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/create_post_btn.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/channel_admins_widget.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/channel_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TelegramChannel telegramChannel = TelegramChannel.empty();
  File? channel_img;
  void _showNotification(void Function(Duration) callback) {
    WidgetsBinding.instance.addPostFrameCallback(callback);
  }

  bool _isLoading = false;

  File? loadCachedImage() {
    String? path = SharedPreferenceServices.getValue(
      APPCONSTANTS.cacheProfilePicturePathKey,
    );
    return path == null ? null : File(path);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<SocialMediaBloc>().add(GetChannelInfoEvent());
      },
      child: BlocConsumer<SocialMediaBloc, SocialMediaState>(
        listener: (context, state) {
          if (state is SocialMediaProfileFetchedState) {
            setState(() {
              for (var profile in state.profiles) {
                if (profile is TelegramChannel) telegramChannel = profile;
              }
            });
          }
        },
        builder: (context, state) {
          _isLoading = state is SocialMediaLoadingState;

          if (state is SocialMediaProfileFetchedState) {
            for (var profile in state.profiles) {
              if (profile is TelegramChannel) telegramChannel = profile;
            }
          } else if (state is SocialMediaLoadingState) {
            _showNotification(
              (_) => NotificationService.showInfo(state.message),
            );
          } else if (state is SocialMediaErrorState) {
            _showNotification(
              (_) => NotificationService.showError(state.error.toString()),
            );
          } else if (state is SocialMediaSuccessState) {
            _showNotification(
              (_) => NotificationService.showSuccess("Success"),
            );
          }

          return Scaffold(
            appBar: AppBar(title: Text(telegramChannel.title)),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: APPCONSTANTS.isMobile
                  ? ListView(
                      children: [
                        ChannelInfoWidget(channel: telegramChannel),
                        const SizedBox(height: 32),
                        ChannelAdminsWidget(admins: telegramChannel.admins),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * .4,
                          height: double.infinity,
                          child: ChannelInfoWidget(channel: telegramChannel),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * .4,
                          height: double.infinity,
                          child: ChannelAdminsWidget(
                            admins: telegramChannel.admins,
                          ),
                        ),
                      ],
                    ),
            ),

            floatingActionButton: CreatePostBtn(),
          );
        },
      ),
    );
  }
}
