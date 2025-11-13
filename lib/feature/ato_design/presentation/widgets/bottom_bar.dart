import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_event.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/anouncement_post_form.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/channel_action_widget.dart';
import 'package:ato_designs/feature/ato_design/presentation/widgets/design_post_from.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomBar extends StatelessWidget {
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
            label: "Post Design",
            color: Theme.of(context).colorScheme.primary,
            background: Theme.of(context).colorScheme.primary.withOpacity(0.08),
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
            background: Theme.of(context).colorScheme.primary.withOpacity(0.08),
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
    );
  }
}
