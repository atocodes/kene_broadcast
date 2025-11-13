import 'package:kene_broadcast/feature/social_media/domain/entities/social_post.dart';
import 'package:kene_broadcast/request_models/DynamicPostBodyModel.dart';
import 'package:kene_broadcast/request_models/anouncement_post_model.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_bloc.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_event.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/anouncement_post_form.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/channel_action_widget.dart';
import 'package:kene_broadcast/feature/social_media/presentation/widgets/design_post_from.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePostBtn extends StatelessWidget {
  CreatePostBtn({required super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: [
          ActionButton(
            icon: Icons.design_services,
            label: "Create Post",
            color: Theme.of(context).colorScheme.primary,
            background: Theme.of(context).colorScheme.primary.withOpacity(0.08),
            onTap: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,

              builder: (_) => DefaultTabController(
                length: 2,
                child: Scaffold(
                  body: TabBarView(
                    children: [
                      DesignPostForm(
                        onSubmit: (DynamicPostBodyModel body) {
                          context.read<SocialMediaBloc>().add(
                            CreatePostEvent(
                              body: SocialPost(
                                content: body,
                                platform: SocialPlatform.all,
                              ),
                            ),
                          );
                        },
                      ),
                      AnouncementPostForm(
                        onSubmit: (AnouncementPostModel body) {
                          context.read<SocialMediaBloc>().add(
                            CreatePostEvent(
                              body: SocialPost(
                                content: body,
                                platform: SocialPlatform.all,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  bottomNavigationBar: TabBar(
                    tabs: [
                      Tab(child: Text("Design Post")),
                      Tab(child: Text("Anouncement Post")),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
