import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:material_symbols_icons/symbols.dart';
import 'package:fieldpulse/core/theme/app_colors.dart';
import 'package:fieldpulse/core/theme/app_typography.dart';
import 'package:fieldpulse/shared/widgets/top_app_bar.dart';
import 'package:fieldpulse/shared/widgets/app_card.dart';
import 'package:fieldpulse/shared/widgets/app_badge.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  final TextEditingController _searchController = TextEditingController();
  
  final String _googleMapsApiKey = 'AIzaSyAGee84_8aFjanTPiFbuXW7XUkya5zQQIY';

  final LatLng _currentLocation = const LatLng(31.5204, 74.3587); // Lahore coordinates
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _markers.add(
      Marker(
        markerId: const MarkerId('current_pos'),
        position: _currentLocation,
        infoWindow: const InfoWindow(title: 'Al-Noor Substation'),
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> _searchPlace(String query) async {
    if (query.isEmpty) return;

    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/textsearch/json?query=$query&key=$_googleMapsApiKey'
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          final result = data['results'][0];
          final lat = result['geometry']['location']['lat'];
          final lng = result['geometry']['location']['lng'];
          final newPos = LatLng(lat, lng);

          setState(() {
            _markers.add(
              Marker(
                markerId: MarkerId(result['place_id']),
                position: newPos,
                infoWindow: InfoWindow(
                  title: result['name'],
                  snippet: result['formatted_address'],
                ),
              ),
            );
          });

          mapController.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: newPos, zoom: 15),
            ),
          );
        } else {
          _showError('Location not found');
        }
      } else {
        _showError('Search failed. Please try again.');
      }
    } catch (e) {
      _showError('Error connecting to map services');
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMapArea(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSearchBar(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Visit Stops', style: AppTypography.textTheme.headlineSmall),
                      Text('12 JUN 2026', style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.muted)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildStopCard(
                    title: 'Al-Noor Substation',
                    time: '09:30 AM - Current',
                    icon: Symbols.bolt,
                    iconBg: AppColors.tealLight,
                    iconColor: AppColors.teal,
                    badgeText: 'On-Site',
                    badgeType: AppBadgeType.teal,
                  ),
                  const SizedBox(height: 10),
                  _buildStopCard(
                    title: 'Gulberg Hub',
                    time: '08:00 AM - 09:15 AM',
                    icon: Symbols.check_circle,
                    iconBg: AppColors.cardLow,
                    iconColor: AppColors.inkSoft,
                    badgeText: 'Arrived',
                    badgeType: AppBadgeType.green,
                  ),
                  const SizedBox(height: 14),
                  _buildStatsRow(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search Landmark or Place...',
          hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
          prefixIcon: const Icon(Symbols.search, color: AppColors.teal),
          suffixIcon: IconButton(
            icon: const Icon(Symbols.send, color: AppColors.teal),
            onPressed: () => _searchPlace(_searchController.text),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onSubmitted: _searchPlace,
      ),
    );
  }

  Widget _buildMapArea() {
    return Container(
      height: 300,
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.line))),
      child: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(target: _currentLocation, zoom: 14.0),
            markers: _markers,
            myLocationEnabled: true,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          Positioned(
            right: 12,
            top: 14,
            child: Column(
              children: [
                _buildMapFab(Symbols.add, onTap: () => mapController.animateCamera(CameraUpdate.zoomIn())),
                const SizedBox(height: 8),
                _buildMapFab(Symbols.remove, onTap: () => mapController.animateCamera(CameraUpdate.zoomOut())),
                const SizedBox(height: 8),
                _buildMapFab(Symbols.my_location, isTeal: true, onTap: () {
                  mapController.animateCamera(CameraUpdate.newLatLng(_currentLocation));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapFab(IconData icon, {bool isTeal = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: isTeal ? AppColors.teal : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: isTeal ? Colors.white : AppColors.ink),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('DISTANCE', style: AppTypography.textTheme.labelSmall?.copyWith(color: Colors.white70)),
                Text('42.8 km', style: AppTypography.textTheme.titleLarge?.copyWith(color: Colors.white)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFD7E0F4), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('EFFICIENCY', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.inkSoft)),
                Text('14.2 km/l', style: AppTypography.textTheme.titleLarge?.copyWith(color: AppColors.ink)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStopCard({
    required String title,
    required String time,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String badgeText,
    required AppBadgeType badgeType,
  }) {
    return AppCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.textTheme.titleSmall),
                  Text(time, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                ],
              ),
            ],
          ),
          AppBadge(text: badgeText, type: badgeType),
        ],
      ),
    );
  }
}
