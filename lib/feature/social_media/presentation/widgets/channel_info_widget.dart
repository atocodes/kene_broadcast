import "dart:io";

import "package:kene_broadcast/core/common/appConsts.dart";
import "package:kene_broadcast/core/common/appkeys.dart";
import "package:kene_broadcast/core/common/entity/telegram_channel.dart";
import "package:kene_broadcast/feature/social_media/domain/entities/social_profile.dart";
import "package:kene_broadcast/feature/social_media/presentation/bloc/social_media_bloc.dart";
import "package:kene_broadcast/feature/social_media/presentation/bloc/social_media_event.dart";
import "package:kene_broadcast/feature/social_media/presentation/widgets/channel_update_form.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";

class ChannelInfoWidget extends StatefulWidget {
  final TelegramChannel channel;
  File? channel_image;
  ChannelInfoWidget({required this.channel, this.channel_image});

  @override
  State<ChannelInfoWidget> createState() => _ChannelInfoWidgetState();
}

class _ChannelInfoWidgetState extends State<ChannelInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        // Top section: icon, name, subscribers
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(100),
                clipBehavior: Clip.antiAlias,
                child: widget.channel_image == null
                    ? const Icon(
                        Icons.campaign_outlined,
                        color: Colors.white,
                        size: 36,
                      )
                    : Image.file(widget.channel_image!),
              ),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.channel.title.isNotEmpty
                      ? widget.channel.title
                      : "Channel",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${widget.channel.subscribers} subscribers",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => ChannelUpdateForm(
                  channel: SocialProfile(
                    oldBio: widget.channel.description,
                    oldTitle: widget.channel.title,
                    title: widget.channel.title,
                    bio: widget.channel.description,
                  ),
                  onSubmit: (TelegramChannelUpdate telegramChanelUpdate) =>
                      context.read<SocialMediaBloc>().add(
                        UpdateProfileEvent(
                          update: SocialProfile(
                            oldBio: widget.channel.description,
                            oldTitle: widget.channel.title,
                            title: telegramChanelUpdate.title,
                            bio: telegramChanelUpdate.bio,
                            imgPath: telegramChanelUpdate.imgPath,
                          ),
                        ),
                      ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        // About section
        Text(
          "About",
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          widget.channel.description.isNotEmpty
              ? widget.channel.description
              : "No description.",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
        ),
        const SizedBox(height: 28),
        // Info rows
        _InfoRow(
          icon: Icons.fingerprint,
          label: "ID",
          value: "${widget.channel.id}",
        ),
        const SizedBox(height: 12),
        _InfoRow(
          icon: Icons.category_outlined,
          label: "Type",
          value: widget.channel.type.isNotEmpty
              ? widget.channel.type
              : "Channel",
        ),
        const SizedBox(height: 12),
        if (widget.channel.username.isNotEmpty)
          _InfoRow(
            icon: Icons.alternate_email,
            label: "Username",
            valueWidget: GestureDetector(
              onTap: () async {
                final url = Uri.parse(
                  "${APPCONSTANTS.telegram_base_url}/${widget.channel.username}",
                );
                if (await canLaunchUrl(url)) {
                  launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
              child: Text(
                "@${widget.channel.username}",
                style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final Widget? valueWidget;
  const _InfoRow({
    required this.icon,
    required this.label,
    this.value,
    this.valueWidget,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.grey[600], size: 22),
        const SizedBox(width: 12),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 8),
        Expanded(
          child:
              valueWidget ??
              Text(
                value ?? '',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
        ),
      ],
    );
  }
}
