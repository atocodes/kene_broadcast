import 'dart:io';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';
import 'package:ato_designs/core/services/notification_service.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_bloc.dart';
import 'package:ato_designs/feature/ato_design/presentation/bloc/ato_designs_channel_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AnouncementPostForm extends StatefulWidget {
  final void Function(AnouncementPostModel) onSubmit;

  const AnouncementPostForm({super.key, required this.onSubmit});

  @override
  State<AnouncementPostForm> createState() => _AnouncementPostFormState();
}

class _AnouncementPostFormState extends State<AnouncementPostForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _footerNoteController = TextEditingController();
  final List<String> _imagePaths = [];
  bool _isLoading = false;

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        // _imagePaths.clear();
        _imagePaths.addAll(images.map((x) => x.path));
      });
    }
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      final model = AnouncementPostModel(
        title: _titleController.text.trim().isEmpty
            ? null
            : _titleController.text.trim(),
        body: _bodyController.text.trim(),
        footer_note: _footerNoteController.text.trim().isEmpty
            ? null
            : _footerNoteController.text.trim(),
        imgs: _imagePaths,
      );
      widget.onSubmit(model);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _footerNoteController.dispose();
    super.dispose();
  }

  void _updateLoading(bool value) {
    setState(() {
      _isLoading = value;
    });
  }

  Future<void> _closeForm() async {
    await Future.delayed(Duration(seconds: 3));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    const spacing = SizedBox(height: 22);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<AtoDesignsChannelBloc, AtoDesignsChannelState>(
      listener: (context, state) {
        if (state is AtoDesignsPostingAnouncementState) {
          _updateLoading(true);
        } else if (state is AtoDesignsPostingSuccessState) {
          _updateLoading(false);
          _closeForm();
        } else if (state is AtoDesignsChannelErrorState) {
          _updateLoading(false);
        }
      },
      child: Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: SingleChildScrollView(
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
                    "Create Announcement Post",
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  spacing,
                  _buildField(
                    "Title (optional)",
                    _titleController,
                    Icons.title,
                    colorScheme,
                    required: false,
                  ),
                  spacing,
                  _buildField(
                    "Body",
                    _bodyController,
                    Icons.text_snippet,
                    colorScheme,
                    maxLines: 5,
                    required: true,
                  ),
                  spacing,
                  _buildField(
                    "Footer Note (optional)",
                    _footerNoteController,
                    Icons.note,
                    colorScheme,
                    required: false,
                  ),
                  spacing,
                  TextButton.icon(
                    onPressed: _pickImages,
                    icon: Icon(
                      Icons.image_outlined,
                      color: colorScheme.primary,
                    ),
                    label: Text(
                      "Add Images",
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
                  if (_imagePaths.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: _imagePaths
                            .map(
                              (path) => GestureDetector(
                                onDoubleTap: () => setState(() {
                                  _imagePaths.removeWhere(
                                    (imgPath) => imgPath == path,
                                  );
                                }),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    File(path),
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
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
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        _isLoading ? "Posting..." : "Post Announcement",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon,
    ColorScheme colorScheme, {
    int maxLines = 1,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: colorScheme.primary),
        filled: true,
        fillColor: colorScheme.surfaceVariant.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 14,
        ),
      ),
      validator: (value) => required && (value == null || value.trim().isEmpty)
          ? "This field is required"
          : null,
    );
  }
}
