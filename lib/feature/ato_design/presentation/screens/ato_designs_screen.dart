import 'dart:io';

import 'package:ato_designs/core/common/appConsts.dart';
import 'package:ato_designs/core/common/appkeys.dart';
import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/services/shared_preference_services.dart';
import 'package:ato_designs/core/services/notification_service.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_state.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/bottom_bar.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_admins_widget.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_info_widget.dart';
import 'package:ato_designs/feature/settings/presentation/widgets/settings_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AtoDesignsScreen extends StatefulWidget {
  const AtoDesignsScreen({super.key});

  @override
  State<AtoDesignsScreen> createState() => _AtoDesignsScreenState();
}

class _AtoDesignsScreenState extends State<AtoDesignsScreen> {
  TelegramChannel atoDesignsChannel = TelegramChannel.empty();
  File? channel_img;
  void _showNotification(void Function(Duration) callback) {
    WidgetsBinding.instance.addPostFrameCallback(callback);
  }

  bool _isLoading = false;

  File? loadCachedImage() {
    String? path = SharedPreferenceServices.getValue(
      AppKeys.cacheProfilePicturePathKey,
    );
    return path == null ? null : File(path);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AtoDesignsChannelBloc>().add(GetChannelInfoEvent());
      },
      child: BlocConsumer<AtoDesignsChannelBloc, AtoDesignsChannelState>(
        listener: (context, state) {
          if (state is AtoDesignsChannelInfoFetchedSuccessfulyState) {
            setState(() {
              atoDesignsChannel = state.telegramChannel;
            });
          }
        },
        builder: (context, state) {
          _isLoading = state is AtoDesignsLoadingState;

          if (state is AtoDesignsChannelInfoFetchedSuccessfulyState) {
            atoDesignsChannel = state.telegramChannel;
          } else if (state is AtoDesignsLoadingState) {
            _showNotification(
              (_) => NotificationService.showInfo(state.content),
            );
          } else if (state is AtoDesignsChannelErrorState) {
            _showNotification(
              (_) => NotificationService.showError(state.error.toString()),
            );
          } else if (state is AtoDesignsPostingSuccessState) {
            _showNotification(
              (_) => NotificationService.showSuccess(state.resoponse?.status),
            );
          } else if (state is AtoDesignsUpdatingChannelInfo) {
            _showNotification(
              (_) => NotificationService.showInfo(state.content),
            );
          } else if (state is AtoDesignsChannelInfoUpdated) {
            _showNotification(
              (_) => NotificationService.showSuccess(state.response?.status),
            );
          }

          return Scaffold(
            appBar: AppBar(title: Text(atoDesignsChannel.title), actions: [SettingsBtn()],),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: APPCONSTANTS.isMobile
                  ? ListView(
                      children: [
                        ChannelInfoWidget(channel: atoDesignsChannel),
                        const SizedBox(height: 32),
                        ChannelAdminsWidget(admins: atoDesignsChannel.admins),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * .4,
                          height: double.infinity,
                          child: ChannelInfoWidget(channel: atoDesignsChannel),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * .4,
                          height: double.infinity,
                          child: APPCONSTANTS.isMobile
                              ? ChannelAdminsWidget(
                                  admins: atoDesignsChannel.admins,
                                )
                              : ListView(
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Actions",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                          textAlign: TextAlign.start,
                                        ),
                                        BottomBar(),
                                      ],
                                    ),
                                    ChannelAdminsWidget(
                                      admins: atoDesignsChannel.admins,
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
            ),
            bottomNavigationBar: Platform.isAndroid || Platform.isIOS
                ? BottomBar()
                : null,
            floatingActionButton: _isLoading
                ? SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(
                      color: Colors.red,
                      strokeWidth: 3,
                    ),
                  )
                : null,
          );
        },
      ),
    );
  }
}
