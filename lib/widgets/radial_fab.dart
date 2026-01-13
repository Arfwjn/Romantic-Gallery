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

  // Jarak vertikal antar tombol
  static const double _verticalSpacing = 70.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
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
    // Mengambil padding bawah (misal untuk iPhone X atau gesture bar Android)
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // Gunakan StackFit.expand agar widget ini mengisi seluruh layar
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        // 1. OVERLAY (Hanya muncul saat menu terbuka)
        // Berfungsi menutup menu jika user menekan di area kosong
        if (_isExpanded)
          GestureDetector(
            onTap: _toggle,
            behavior:
                HitTestBehavior.opaque, // Menangkap semua sentuhan di layar
            child: Container(
              color:
                  Colors.transparent, // Transparan penuh, tidak ada kotak hitam
            ),
          ),

        // 2. TOMBOL GROUP (Menggunakan Align agar posisi absolut di kanan bawah)
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: EdgeInsets.only(
                right: 16,
                bottom: 16 + bottomPadding // Menghindari tertutup gesture bar
                ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end, // Rata kanan
              children: [
                // MENU ITEMS (Disembunyikan jika tidak expanded)
                // Menggunakan Column biasa agar tumpukan lurus ke atas
                if (_isExpanded || _controller.isAnimating) _buildMenuButtons(),

                const SizedBox(
                    height: 12), // Jarak kecil antara menu dan tombol utama

                // TOMBOL UTAMA (Selalu muncul)
                _buildMainFAB(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuButtons() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _controller.value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildVerticalActionButton(
                icon: Icons.map_outlined,
                label: 'Add from Map',
                onTap: () {
                  _toggle();
                  widget.onAddFromMap();
                },
              ),
              const SizedBox(height: 16),
              _buildVerticalActionButton(
                icon: Icons.photo_camera_outlined,
                label: 'Add Photo',
                onTap: () {
                  _toggle();
                  widget.onAddPhoto();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMainFAB() {
    return FloatingActionButton(
      heroTag: 'main_fab',
      onPressed: _toggle,
      backgroundColor: AppTheme.peachPrimary,
      elevation: 4,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.rotate(
            angle: _controller.value * math.pi / 2, // Putar 90 derajat
            child: Icon(
              _isExpanded ? Icons.close : Icons.add,
              size: 28,
              color: Colors.white,
            ),
          );
        },
      ),
    );
  }

  Widget _buildVerticalActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    // Transformasi slide dari bawah ke atas saat muncul
    final dy = (1.0 - _controller.value) * 20.0;

    return Transform.translate(
      offset: Offset(0, dy),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Label
          Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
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
          ),
          // Mini FAB
          FloatingActionButton(
            heroTag: label,
            mini: true,
            backgroundColor: Colors.white,
            elevation: 4,
            onPressed: onTap,
            child: Icon(icon, color: AppTheme.peachPrimary, size: 22),
          ),
        ],
      ),
    );
  }
}
