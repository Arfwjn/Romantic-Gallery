import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';

class RadialFAB extends StatefulWidget {
  final VoidCallback onAddPhoto;
  final VoidCallback onAddFromMap;

  const RadialFAB({
    super.key,
    required this.onAddPhoto,
    required this.onAddFromMap,
  });

  @override
  State<RadialFAB> createState() => _RadialFABState();
}

class _RadialFABState extends State<RadialFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        if (_isExpanded) _buildOverlay(),
        _buildActionButton(
          icon: Icons.map_outlined,
          label: 'Add from Map',
          angle: math.pi * 0.75,
          onTap: () {
            _toggle();
            widget.onAddFromMap();
          },
        ),
        _buildActionButton(
          icon: Icons.photo_camera_outlined,
          label: 'Add Photo',
          angle: math.pi * 0.5,
          onTap: () {
            _toggle();
            widget.onAddPhoto();
          },
        ),
        _buildMainFAB(),
      ],
    );
  }

  Widget _buildOverlay() {
    return Positioned.fill(
      child: GestureDetector(
        onTap: _toggle,
        child: AnimatedOpacity(
          opacity: _isExpanded ? 0.7 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: Container(
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildMainFAB() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * math.pi / 4,
          child: FloatingActionButton(
            heroTag: 'main_fab',
            onPressed: _toggle,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                _isExpanded ? Icons.close : Icons.add,
                key: ValueKey(_isExpanded),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required double angle,
    required VoidCallback onTap,
  }) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final distance = _controller.value * 80;
        final dx = math.cos(angle) * distance;
        final dy = math.sin(angle) * distance;

        return Transform.translate(
          offset: Offset(dx, dy),
          child: Transform.scale(
            scale: _controller.value,
            child: Opacity(
              opacity: _controller.value,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.blushPink.withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: AppTheme.deepRose,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton(
                    heroTag: label,
                    mini: true,
                    backgroundColor: AppTheme.peachPrimary,
                    onPressed: onTap,
                    child: Icon(icon, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
