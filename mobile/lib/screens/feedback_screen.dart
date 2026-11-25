import 'dart:io';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/tr_text.dart';
import '../widgets/check_ui.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _details = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  static const String _recipient = 'drustiai.app@gmail.com';
  static const int _maxImages = 5;

  static const List<String> _categories = [
    'Incorrect detection',
    'Missed scam',
    'App problem',
    'Suggestion',
  ];

  String _category = 'Incorrect detection';

  bool _confirmed = false;
  bool _isPickingImages = false;
  bool _isPreparingEmail = false;

  final List<XFile> _images = [];

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickImages() async {
    if (_isPickingImages) return;

    final remaining = _maxImages - _images.length;

    if (remaining <= 0) {
      _toast('You can attach a maximum of 5 images.');
      return;
    }

    setState(() {
      _isPickingImages = true;
    });

    try {
      final selectedImages = await _imagePicker.pickMultiImage(
        imageQuality: 85,
      );

      if (!mounted || selectedImages.isEmpty) return;

      final availableSlots = _maxImages - _images.length;
      final imagesToAdd = selectedImages.take(availableSlots).toList();

      setState(() {
        _images.addAll(imagesToAdd);
      });

      if (selectedImages.length > availableSlots) {
        _toast('Only the available image slots were filled. Maximum: 5.');
      }
    } catch (e) {
      if (!mounted) return;
      _toast('Could not select images. Please try again.');
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImages = false;
        });
      }
    }
  }

  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  Future<void> _prepareFeedback() async {
    if (!_confirmed || _isPreparingEmail) return;

    setState(() {
      _isPreparingEmail = true;
    });

    final details = _details.text.trim();

    final subject = 'Drusti AI feedback: $_category';

    final body =
        'Feedback category: $_category\n\n'
        'Details:\n'
        '${details.isEmpty ? "Not provided" : details}';

    try {
      final email = Email(
        recipients: [_recipient],
        subject: subject,
        body: body,
        attachmentPaths: _images.map((image) => image.path).toList(),
      );

      await FlutterEmailSender.send(email);

      if (!mounted) return;
      _toast('Email composer opened. Please review and send your feedback.');
    } on FlutterEmailSenderNotAvailableException {
      if (!mounted) return;
      _toast('No compatible email application is available on this device.');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not prepare feedback email: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPreparingEmail = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      icon: Icons.flag_outlined,
      title: 'Report a mistake',
      subtitle: 'Wrong result or missed scam? Tell us.',
      gap: 10,
      children: [
        RadioGroup<String>(
          groupValue: _category,
          onChanged: (value) {
            if (value == null) return;

            setState(() {
              _category = value;
              _confirmed = false;
            });
          },
          child: Column(
            children: [
              for (final category in _categories)
                RadioListTile<String>(
                  title: Text(category),
                  value: category,
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  contentPadding: EdgeInsets.zero,
                ),
            ],
          ),
        ), // RadioGroup
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                TextField(
                  controller: _details,
                  maxLines: 3,
                  maxLength: 500,
                  buildCounter: (
                    context, {
                    required currentLength,
                    required isFocused,
                    required maxLength,
                  }) => null,
                  decoration: InputDecoration(
                    labelText: context.tr('Optional details'),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    contentPadding: const EdgeInsets.fromLTRB(16, 16, 48, 16),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: ClearButton(controller: _details),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const InfoNote(
              'No personal information, OTPs, passwords or account numbers.',
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _images.length < _maxImages && !_isPickingImages
                    ? _pickImages
                    : null,
                icon: _isPickingImages
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add_photo_alternate_outlined),
                label: Text(
                  '${context.tr('Add images')} (${_images.length}/$_maxImages)',
                ),
              ),
            ),
            if (_images.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (int i = 0; i < _images.length; i++)
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(_images[i].path),
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 3,
                          right: 3,
                          child: IconButton(
                            onPressed: () => _removeImage(i),
                            icon: const Icon(Icons.close),
                            color: Colors.white,
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black54,
                              minimumSize: const Size(26, 26),
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ],
        ),
        ConsentTile(
          value: _confirmed,
          onChanged: _isPreparingEmail
              ? null
              : (value) => setState(() => _confirmed = value),
          text: 'I reviewed the feedback and agree to prepare the email.',
        ),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _confirmed && !_isPreparingEmail
                ? _prepareFeedback
                : null,
            icon: _isPreparingEmail
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.mail_outline),
            label: Text(
              _isPreparingEmail
                  ? 'Preparing email...'
                  : 'Prepare feedback email',
            ),
          ),
        ),
        const InfoNote(
          'Opens an email to drustiai.app@gmail.com. '
          'Only images you choose are attached.',
        ),
      ],
    );
  }
}
