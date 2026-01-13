import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../providers/gallery_provider.dart';
import '../widgets/animated_background.dart';
import '../widgets/gallery_card.dart';
import '../widgets/radial_fab.dart';
import '../widgets/app_drawer.dart';
import 'add_edit_screen.dart';
import 'detail_screen.dart';
import 'map_view_screen.dart';
import 'timeline_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _headerController;
  late Animation<double> _headerAnimation;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _headerAnimation = CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOutCubic,
    );
    _headerController.forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      // -------------------------------------------------------------
      // JANGAN gunakan floatingActionButton: RadialFAB(...) disini!
      // Karena akan membatasi ukuran RadialFAB.
      // -------------------------------------------------------------

      body: Stack(
        children: [
          const AnimatedBackground(),

          // Konten Utama (Header, Filter, Grid)
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildFilterChips(),
                Expanded(child: _buildGalleryGrid()),
              ],
            ),
          ),

          // RadialFAB ditempatkan di paling atas Stack utama (Body)
          // Ini memungkinkannya mengisi layar penuh untuk overlay
          // dan menempatkan tombol di pojok kanan bawah dengan aman.
          RadialFAB(
            onAddPhoto: () => _navigateToAdd(context),
            onAddFromMap: () => _navigateToMapSelection(context),
          ),
        ],
      ),
    );
  }

  // --- Widget helper lainnya tetap sama seperti sebelumnya ---

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _headerAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -0.5),
          end: Offset.zero,
        ).animate(_headerAnimation),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu_rounded, size: 28),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Memories',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    Text(
                      'Cherished moments captured forever',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              _buildHeartIcon(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeartIcon() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.8, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFB5C2), Color(0xFFFF9F9F)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFB5C2).withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.favorite,
              color: Colors.white,
              size: 24,
            ),
          ),
        );
      },
      onEnd: () {
        setState(() {});
      },
    );
  }

  Widget _buildFilterChips() {
    return Consumer<GalleryProvider>(
      builder: (context, provider, _) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _buildFilterChip('All', GalleryFilter.all, provider),
              _buildFilterChip('Favorites', GalleryFilter.favorites, provider),
              _buildFilterChip('With Music', GalleryFilter.withMusic, provider),
              _buildFilterChip(
                  'With Location', GalleryFilter.withLocation, provider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(
      String label, GalleryFilter filter, GalleryProvider provider) {
    final isSelected = provider.currentFilter == filter;
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: FilterChip(
          label: Text(label),
          selected: isSelected,
          onSelected: (_) => provider.setFilter(filter),
          backgroundColor: Colors.white,
          selectedColor: const Color(0xFFFFB5C2),
          checkmarkColor: Colors.white,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
          elevation: isSelected ? 4 : 2,
          shadowColor: const Color(0xFFFFB5C2).withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryGrid() {
    return Consumer<GalleryProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFB5C2)),
            ),
          );
        }

        if (provider.items.isEmpty) {
          return _buildEmptyState();
        }

        return MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          padding: const EdgeInsets.all(20),
          itemCount: provider.items.length,
          itemBuilder: (context, index) {
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 400 + (index * 100)),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: Opacity(
                    opacity: value,
                    child: child,
                  ),
                );
              },
              child: GalleryCard(
                item: provider.items[index],
                onTap: () => _navigateToDetail(context, provider.items[index]),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Opacity(
                  opacity: value,
                  child: child,
                ),
              );
            },
            child: Icon(
              Icons.photo_library_outlined,
              size: 100,
              color: const Color(0xFFFFB5C2).withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No memories yet',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to add your first moment',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _navigateToAdd(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddEditScreen(),
      ),
    );
  }

  void _navigateToMapSelection(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MapViewScreen(selectionMode: true),
      ),
    ).then((result) {
      if (result != null && result is Map<String, dynamic>) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddEditScreen(
              initialLocation: result,
            ),
          ),
        );
      }
    });
  }

  void _navigateToDetail(BuildContext context, item) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            DetailScreen(item: item),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }
}
