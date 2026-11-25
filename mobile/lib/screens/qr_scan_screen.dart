import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScanScreen extends StatefulWidget {
  const QrScanScreen({super.key});

  @override
  State<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends State<QrScanScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final ImagePicker _picker = ImagePicker();

  bool _handled = false;
  bool _picking = false;
  String? _error;

  // Where the user last tapped, to draw a small focus ring.
  Offset? _focusPoint;
  Timer? _focusTimer;

  void _showFocusRing(Offset point) {
    _focusTimer?.cancel();
    setState(() => _focusPoint = point);
    _focusTimer = Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _focusPoint = null);
    });
  }

  String? _firstValue(BarcodeCapture? capture) {
    if (capture == null) return null;

    return capture.barcodes
        .map((barcode) => barcode.rawValue?.trim())
        .whereType<String>()
        .where((value) => value.isNotEmpty)
        .firstOrNull;
  }

  // Shared by the camera and the gallery.
  Future<void> _finish(String value) async {
    if (_handled) return;
    _handled = true;

    await _controller.stop();

    if (!mounted) return;

    // Return the decoded content to Drusti AI.
    // Never open the decoded URL automatically.
    Navigator.of(context).pop(value);
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled) return;

    final value = _firstValue(capture);
    if (value == null) return;

    await _finish(value);
  }

  Future<void> _pickFromGallery() async {
    if (_picking || _handled) return;

    setState(() {
      _picking = true;
      _error = null;
    });

    try {
      final image = await _picker.pickImage(source: ImageSource.gallery);

      if (image == null) return;

      final capture = await _controller.analyzeImage(image.path);
      final value = _firstValue(capture);

      if (value == null) {
        if (mounted) {
          setState(() => _error = 'No QR code found in this image.');
        }
        return;
      }

      await _finish(value);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not read this image. Try another.');
      }
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  @override
  void dispose() {
    _focusTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR code')),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Point your camera at a QR code. '
                'Drusti AI will show its content before analysis. '
                'No website will be opened automatically.',
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Listener(
                      // Only draws the ring; the scanner handles the focus.
                      onPointerDown: (event) =>
                          _showFocusRing(event.localPosition),
                      child: MobileScanner(
                        controller: _controller,
                        onDetect: _onDetect,
                        tapToFocus: true,
                        errorBuilder: (context, error) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Text(
                                'Camera unavailable or permission denied. '
                                'Allow camera access in Android Settings '
                                'and try again.',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if (_focusPoint != null)
                    Positioned(
                      left: _focusPoint!.dx - 32,
                      top: _focusPoint!.dy - 32,
                      child: IgnorePointer(
                        child: TweenAnimationBuilder<double>(
                          key: ValueKey(_focusPoint),
                          tween: Tween<double>(begin: 1.5, end: 1),
                          duration: const Duration(milliseconds: 250),
                          builder: (context, scale, child) =>
                              Transform.scale(scale: scale, child: child),
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: ValueListenableBuilder<MobileScannerState>(
                      valueListenable: _controller,
                      builder: (context, state, _) {
                        final unavailable =
                            state.torchState == TorchState.unavailable;
                        final on = state.torchState == TorchState.on;

                        return IconButton.filled(
                          tooltip: on ? 'Turn torch off' : 'Turn torch on',
                          onPressed: unavailable
                              ? null
                              : _controller.toggleTorch,
                          icon: Icon(on ? Icons.flash_on : Icons.flash_off),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _picking ? null : _pickFromGallery,
                      icon: _picking
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.photo_library_outlined),
                      label: const Text('From gallery'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                      label: const Text('Cancel scan'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
