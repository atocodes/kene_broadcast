import 'dart:io';

import 'package:ato_designs/core/common/appkeys.dart';
import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/services/shared_preference_services.dart';
import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:ato_designs/core/services/notification_service.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_state.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/anouncement_post_form.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_action_widget.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_admins_widget.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_info_widget.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_update_form.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/design_post_from.dart';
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
            appBar: AppBar(
              title: Text(
                atoDesignsChannel.title.isEmpty
                    ? "Ato Designs"
                    : atoDesignsChannel.title,
              ),
              actions: [
                ElevatedButton.icon(
                  label: Text("Edit Channel"),
                  icon: Icon(Icons.edit),
                  onPressed: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => ChannelUpdateForm(
                      channel: atoDesignsChannel,
                      onSubmit: (TelegramChannelUpdate telegramChanelUpdate) =>
                          context.read<AtoDesignsChannelBloc>().add(
                            UpdateChannelInfoEvent(
                              update: telegramChanelUpdate,
                            ),
                          ),
                    ),
                  ),
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Platform.isAndroid || Platform.isIOS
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
                          child: ChannelAdminsWidget(
                            admins: atoDesignsChannel.admins,
                          ),
                        ),
                      ],
                    ),
            ),
            bottomNavigationBar: BottomAppBar(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ActionButton(
                    icon: Icons.design_services,
                    label: "Post Design",
                    color: Theme.of(context).colorScheme.primary,
                    background: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.08),
                    onTap: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (_) => DesignPostForm(
                        onSubmit: (DynamicPostBodyModel body) {
                          context.read<AtoDesignsChannelBloc>().add(
                            CreateDynamicPostEvent(body: body),
                          );
                        },
                      ),
                    ),
                  ),
                  ActionButton(
                    icon: Icons.broadcast_on_home,
                    label: "Post Content",
                    color: Theme.of(context).colorScheme.primary,
                    background: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.08),
                    onTap: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (_) => AnouncementPostForm(
                        onSubmit: (AnouncementPostModel body) {
                          context.read<AtoDesignsChannelBloc>().add(
                            CreateAnouncemtnPostEvent(body: body),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
