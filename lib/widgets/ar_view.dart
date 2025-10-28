// lib/widgets/ar_view.dart
import 'package:flutter/material.dart';
import 'package:arcore_flutter_plugin/arcore_flutter_plugin.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

class ARView extends StatefulWidget {
  final String modelPath;          // e.g. "assets/models/c1.gltf"
  const ARView({super.key, required this.modelPath});

  @override
  State<ARView> createState() => _ARViewState();
}

class _ARViewState extends State<ARView> {
  ArCoreController? _controller;
  double _scale = 1.0;
  double _rotation = 0.0;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _onArCoreViewCreated(ArCoreController controller) {
    _controller = controller;
    _addModel();
  }

  Future<void> _addModel() async {
    final node = ArCoreReferenceNode(
      name: 'car',
      object3DFileName: widget.modelPath,
      position: vector.Vector3(0, 0, -1),
      scale: vector.Vector3(_scale, _scale, _scale),
      rotation: vector.Vector4(0, _rotation, 0, 1),
    );
    await _controller?.addArCoreNode(node);
  }

  void _updateScale(double delta) {
    setState(() => _scale = (_scale + delta).clamp(0.5, 2.0));
    _refresh();
  }

  void _updateRotation(double delta) {
    setState(() => _rotation = (_rotation + delta) % 360);
    _refresh();
  }

  Future<void> _refresh() async {
    await _controller?.removeNode(nodeName: 'car');
    await _addModel();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ArCoreView(
          onArCoreViewCreated: _onArCoreViewCreated,
          enableTapRecognizer: true,
          enablePlaneRenderer: true,
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FloatingActionButton(
                heroTag: 'scaleDown',
                mini: true,
                onPressed: () => _updateScale(-0.1),
                child: const Icon(Icons.zoom_out),
              ),
              FloatingActionButton(
                heroTag: 'scaleUp',
                mini: true,
                onPressed: () => _updateScale(0.1),
                child: const Icon(Icons.zoom_in),
              ),
              FloatingActionButton(
                heroTag: 'rotateLeft',
                mini: true,
                onPressed: () => _updateRotation(-15),
                child: const Icon(Icons.rotate_left),
              ),
              FloatingActionButton(
                heroTag: 'rotateRight',
                mini: true,
                onPressed: () => _updateRotation(15),
                child: const Icon(Icons.rotate_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}