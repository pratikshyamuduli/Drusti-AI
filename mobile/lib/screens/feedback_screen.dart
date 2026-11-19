import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:image_picker/image_picker.dart';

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

  // Select images from the phone gallery.
  Future<void> _pickImages() async {
    if (_isPickingImages) return;

    final remaining = _maxImages - _images.length;

    if (remaining <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You can attach a maximum of 5 images.')),
      );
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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Only the available image slots were filled. Maximum: 5.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not select images. Please try again.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImages = false;
        });
      }
    }
  }

  // Remove a selected image.
  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  // Open an email draft with the fixed recipient and attachments.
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

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Email composer opened. Please review and send your feedback.',
          ),
        ),
      );
    } on FlutterEmailSenderNotAvailableException {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No compatible email application is available on this device.',
          ),
        ),
      );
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
    return Scaffold(
      appBar: AppBar(title: const Text('Report a mistake')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Choose your feedback type.'),

          const SizedBox(height: 12),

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
                  RadioListTile<String>(title: Text(category), value: category),
              ],
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: _details,
            maxLines: 4,
            maxLength: 500,
            decoration: const InputDecoration(
              labelText: 'Optional details',
              hintText:
                  'Describe the issue without sharing private information.',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Please don't include personal information, OTPs, "
            'passwords and account numbers in this form.',
            style: TextStyle(fontSize: 13, color: Colors.orangeAccent),
          ),

          const SizedBox(height: 20),

          const Text(
            'Attach images (optional)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 6),

          Text(
            'You can attach up to $_maxImages images. '
            '${_images.length}/$_maxImages selected.',
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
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
              _isPickingImages ? 'Selecting images...' : 'Add images',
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
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          File(_images[i].path),
                          width: 95,
                          height: 95,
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
                            minimumSize: const Size(28, 28),
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ],

          const SizedBox(height: 20),

          CheckboxListTile(
            value: _confirmed,
            onChanged: _isPreparingEmail
                ? null
                : (value) {
                    setState(() {
                      _confirmed = value ?? false;
                    });
                  },
            title: const Text(
              'I reviewed the feedback and agree to prepare the email.',
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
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

          const SizedBox(height: 18),

          const Text(
            'The email will be addressed to drustiai.app@gmail.com. '
            'Review the recipient, sender account, subject, body and '
            'attachments before pressing Send.\n\n'
            'No analyzed SMS, URL or email text is attached automatically. '
            'Only images selected by you are included.',
          ),
        ],
      ),
    );
  }
}
