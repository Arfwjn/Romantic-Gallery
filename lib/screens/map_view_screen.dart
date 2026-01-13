import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import '../providers/gallery_provider.dart';
import '../models/gallery_item.dart';
import '../theme/app_theme.dart';
import 'detail_screen.dart';

class MapViewScreen extends StatefulWidget {
  final bool selectionMode;

  const MapViewScreen({
    super.key,
    this.selectionMode = false,
  });

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  LatLng? _selectedLocation;
  String? _selectedLocationName;

  @override
  void initState() {
    super.initState();
    if (!widget.selectionMode) {
      _loadMarkers();
    }
  }

  void _loadMarkers() {
    final provider = context.read<GalleryProvider>();
    final itemsWithLocation = provider.items.where(
      (item) => item.latitude != null && item.longitude != null,
    );

    final markers = itemsWithLocation.map((item) {
      return Marker(
        markerId: MarkerId(item.id),
        position: LatLng(item.latitude!, item.longitude!),
        infoWindow: InfoWindow(
          title: item.title,
          snippet: item.description,
          onTap: () => _navigateToDetail(item),
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          BitmapDescriptor.hueRose,
        ),
      );
    }).toSet();

    setState(() {
      _markers = markers;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.selectionMode ? 'Select Location' : 'Map View'),
        actions: widget.selectionMode
            ? [
                IconButton(
                  icon: const Icon(Icons.check_rounded),
                  onPressed: _selectedLocation != null
                      ? () => Navigator.pop(context, {
                            'latitude': _selectedLocation!.latitude,
                            'longitude': _selectedLocation!.longitude,
                            'locationName': _selectedLocationName,
                          })
                      : null,
                ),
              ]
            : null,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(-6.2088, 106.8456), // Jakarta default
              zoom: 12,
            ),
            markers: _markers,
            onMapCreated: (controller) => _mapController = controller,
            onTap: widget.selectionMode ? _onMapTap : null,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            mapToolbarEnabled: false,
          ),
          if (widget.selectionMode && _selectedLocation != null)
            _buildLocationCard(),
        ],
      ),
    );
  }

  Widget _buildLocationCard() {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFD4B8), Color(0xFFFFB5C2)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppTheme.blushPink.withOpacity(0.4),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Row(
              children: [
                Icon(Icons.location_on_rounded, color: Colors.white),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Location Selected',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            if (_selectedLocationName != null) ...[
              const SizedBox(height: 8),
              Text(
                _selectedLocationName!,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 8),
            Text(
              '${_selectedLocation!.latitude.toStringAsFixed(6)}, '
              '${_selectedLocation!.longitude.toStringAsFixed(6)}',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onMapTap(LatLng position) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String? locationName;
      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        locationName = [
          placemark.name,
          placemark.locality,
          placemark.country,
        ].where((e) => e != null && e.isNotEmpty).join(', ');
      }

      setState(() {
        _selectedLocation = position;
        _selectedLocationName = locationName ?? 'Selected Location';
        _markers = {
          Marker(
            markerId: const MarkerId('selected'),
            position: position,
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRose,
            ),
          ),
        };
      });

      _mapController?.animateCamera(
        CameraUpdate.newLatLng(position),
      );
    } catch (e) {
      debugPrint('Error getting location name: $e');
    }
  }

  void _navigateToDetail(GalleryItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(item: item),
      ),
    );
  }
}
