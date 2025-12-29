import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/api_service.dart';
import '../models/coffee_grade.dart';
import '../widgets/grade_result_card.dart';
import '../widgets/loading_dialog.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    if (kIsWeb) {
      // Camera not available on web
      _showWebNotSupportedDialog();
      return;
    }

    try {
      // Request camera permission
      final cameraPermission = await Permission.camera.request();
      if (!cameraPermission.isGranted) {
        _showPermissionDialog();
        return;
      }

      // Get available cameras
      _cameras = await availableCameras();

      if (_cameras != null && _cameras!.isNotEmpty) {
        // Use back camera by default
        final backCamera = _cameras!.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
          orElse: () => _cameras!.first,
        );

        _cameraController = CameraController(
          backCamera,
          ResolutionPreset.high,
          enableAudio: false,
        );

        await _cameraController!.initialize();

        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      _showErrorDialog('Camera Error', 'Failed to initialize camera: $e');
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Camera Permission Required'),
        content: const Text(
          'This app needs camera access to scan coffee beans. Please grant camera permission in settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showWebNotSupportedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Camera Not Available'),
        content: const Text(
            'Live camera scanning is not available on web browsers. Please use the Test Image or Gallery options from the home screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _captureAndGrade() async {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized ||
        _isProcessing) {
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      // Capture image
      final XFile image = await _cameraController!.takePicture();

      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const LoadingDialog(),
      );

      // Convert image to base64
      final bytes = await image.readAsBytes();
      final base64Image = base64Encode(bytes);

      // Get grade from API
      final grade = await ApiService.gradeCoffee(base64Image);

      // Close loading dialog
      Navigator.of(context).pop();

      // Show results
      _showGradeResult(grade);
    } catch (e) {
      // Close loading dialog if open
      Navigator.of(context).pop();
      _showErrorDialog('Grading Error', e.toString());
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  void _showGradeResult(CoffeeGrade grade) {
    showDialog(
      context: context,
      builder: (context) => GradeResultCard(grade: grade),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Scanner'),
        centerTitle: true,
        backgroundColor: Colors.brown.shade800,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                if (_isCameraInitialized && _cameraController != null)
                  CameraPreview(_cameraController!),
                if (!_isCameraInitialized)
                  Container(
                    color: Colors.black,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Initializing Camera...',
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Overlay guide
                if (_isCameraInitialized)
                  Positioned.fill(
                    child: CustomPaint(painter: ScannerOverlayPainter()),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.brown.shade800,
            child: Column(
              children: [
                Text(
                  'Position coffee beans within the frame',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _isProcessing ? null : _captureAndGrade,
                        icon: _isProcessing
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : const Icon(Icons.camera),
                        label: Text(
                          _isProcessing ? 'Processing...' : 'Capture & Grade',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              _isProcessing ? Colors.grey : Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Back'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScannerOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();

    // Draw corner brackets
    final cornerLength = 40.0;
    final cornerWidth = 4.0;

    // Top-left corner
    path.moveTo(50, 50 + cornerLength);
    path.lineTo(50, 50);
    path.lineTo(50 + cornerLength, 50);

    // Top-right corner
    path.moveTo(size.width - 50 - cornerLength, 50);
    path.lineTo(size.width - 50, 50);
    path.lineTo(size.width - 50, 50 + cornerLength);

    // Bottom-left corner
    path.moveTo(50, size.height - 50 - cornerLength);
    path.lineTo(50, size.height - 50);
    path.lineTo(50 + cornerLength, size.height - 50);

    // Bottom-right corner
    path.moveTo(size.width - 50 - cornerLength, size.height - 50);
    path.lineTo(size.width - 50, size.height - 50);
    path.lineTo(size.width - 50, size.height - 50 - cornerLength);

    canvas.drawPath(path, paint);

    // Draw center guide
    final centerPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    // Center circle
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 30, centerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
