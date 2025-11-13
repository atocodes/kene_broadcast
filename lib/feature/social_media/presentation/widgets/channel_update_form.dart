import 'dart:io';
import 'package:kene_broadcast/core/common/entity/telegram_channel.dart';
import 'package:kene_broadcast/core/services/notification_service.dart';
import 'package:kene_broadcast/feature/social_media/domain/entities/social_profile.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_bloc.dart';
import 'package:kene_broadcast/feature/social_media/presentation/bloc/social_media_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ChannelUpdateForm extends StatefulWidget {
  SocialProfile channel;
  final void Function(TelegramChannelUpdate) onSubmit;

  ChannelUpdateForm({super.key, required this.onSubmit, required this.channel});

  @override
  State<ChannelUpdateForm> createState() => _ChannelUpdateFormState();
}

class _ChannelUpdateFormState extends State<ChannelUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bioController = TextEditingController();
  String? _imgPath;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.channel.title ?? "";
    _bioController.text = widget.channel.bio ?? "";
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _imgPath = image.path;
      });
    }
  }

  void _handleSubmit() {
    final hasChanged =
        widget.channel.oldBio != _bioController.text.trim() ||
        widget.channel.title != _titleController.text.trim() ||
        _imgPath != widget.channel.imgPath;


    if(!hasChanged){
      NotificationService.showWarning("No changes detected in channel info");
      return;
    }
    if (_formKey.currentState!.validate()) {
      final update = TelegramChannelUpdate(
        title: _titleController.text.trim().isEmpty
            ? null
            : _titleController.text.trim(),
        bio: _bioController.text.trim().isEmpty
            ? null
            : _bioController.text.trim(),
        imgPath: _imgPath,
        oldBio: widget.channel.oldBio,
        oldTitle: widget.channel.oldTitle,
      );
      widget.onSubmit(update);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _updateLoading(bool value) {
    setState(() {
      _isLoading = value;
    });
  }

  Future<void> _closeDialog() async {
    await Future.delayed(Duration(seconds: 2));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    const spacing = SizedBox(height: 22);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<SocialMediaBloc, SocialMediaState>(
      listener: (context, state) {
        if (state is SocialMediaLoadingState) {
          _updateLoading(true);
        } else if (state is SocialMediaErrorState) {
          _updateLoading(false);
        } else if (state is SocialMediaProfileFetchedState) {
          NotificationService.showSuccess("Channel Info Updated");
          _updateLoading(false);
          _closeDialog();
        }
      },
      child: Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 18),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Text(
                  "Update Channel",
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                spacing,
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: "Channel Name",
                    prefixIcon: Icon(Icons.title, color: colorScheme.primary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Channel name is required";
                    }
                    return null;
                  },
                ),
                spacing,
                TextFormField(
                  controller: _bioController,
                  decoration: InputDecoration(
                    labelText: "Bio",
                    prefixIcon: Icon(
                      Icons.info_outline,
                      color: colorScheme.primary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Bio is required";
                    }
                    return null;
                  },
                ),
                spacing,
                TextButton.icon(
                  onPressed: _pickImage,
                  icon: Icon(Icons.image_outlined, color: colorScheme.primary),
                  label: Text(
                    "Select Profile Picture",
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                    foregroundColor: colorScheme.primary,
                    textStyle: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
                if (_imgPath != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(_imgPath!),
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _handleSubmit,
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : const Text("Update Channel"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
