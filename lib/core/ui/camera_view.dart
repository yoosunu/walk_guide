import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:walk_guide/core/utils/feedback_manager.dart';
import 'package:walk_guide/core/utils/permission_manager.dart';

class CameraView extends StatefulWidget {
  const CameraView({super.key});

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  CameraController? _controller;
  bool _isPermissionGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final granted = await PermissionManager.requestCameraPermission();
    if (granted) {
      setState(() => _isPermissionGranted = true);
      _initCamera();
    }
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    _controller = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    try {
      await _controller!.initialize();
      _controller!.startImageStream((CameraImage image) {
        // call Decision Engine here
        print("프레임 수신 중: ${image.width}x${image.height}");
      });
      if (mounted) setState(() {});
    } catch (e) {
      print("카메라 초기화 에러: $e");
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isPermissionGranted) {
      return const Scaffold(body: Center(child: Text("카메라 권한을 허용해주세요.")));
    }

    if (_controller == null || !_controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            flex: 8,
            child: Stack(
              children: [
                CameraPreview(_controller!),
                const Positioned(
                  top: 50,
                  left: 20,
                  child: Text(
                    "감지 모드 활성",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.grey[900],
              child: ElevatedButton.icon(
                onPressed: () async {
                  await FeedbackManager.justTts("테스트 메세지 입니다.");
                },
                icon: const Icon(Icons.record_voice_over, color: Colors.white),
                label: const Text(
                  "현재 상황 음성 안내",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade900,
                  side: const BorderSide(color: Colors.black, width: 2.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.grey[900],
              child: ElevatedButton.icon(
                onPressed: () async {
                  FeedbackManager.justVibrate();
                },
                icon: const Icon(Icons.vibration, color: Colors.white),
                label: const Text(
                  "진통 테스트",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade900,
                  side: const BorderSide(color: Colors.black, width: 2.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
