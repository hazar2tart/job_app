import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:vote_app/home/my_home_page.dart';
import 'package:vote_app/home/navigation/navigationbar.dart';
import 'package:vote_app/home/util/colors.dart';

class LebanonRegionMapPage extends StatefulWidget {
  const LebanonRegionMapPage({super.key});

  @override
  State<LebanonRegionMapPage> createState() => _LebanonRegionMapPageState();
}

class _LebanonRegionMapPageState extends State<LebanonRegionMapPage>
    with SingleTickerProviderStateMixin {
  final MapController mapController = MapController();
  late AnimationController _animationController;
  late Animation<double> _animation;

  final Map<String, LatLng> lebanonRegions = {
    'بيروت': LatLng(33.8938, 35.5018),
    'طرابلس': LatLng(34.4381, 35.8308),
    'صيدا': LatLng(33.5606, 35.3750),
    'صور': LatLng(33.2730, 35.1939),
    'زحلة': LatLng(33.8467, 35.9020),
  };

  // Region icons and colors
  final Map<String, IconData> regionIcons = {
    'بيروت': Icons.location_city,
    'طرابلس': Icons.anchor,
    'صيدا': Icons.waves,
    'صور': Icons.beach_access,
    'زحلة': Icons.terrain,
  };

  String selectedRegion = 'بيروت';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onRegionSelected(String region) {
    final target = lebanonRegions[region]!;
    setState(() {
      selectedRegion = region;
      _isLoading = true;
    });

    // Animate map movement
    mapController.move(target, 13.0);

    // Show loading state for a moment
    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() => _isLoading = false);

      // Navigate after a short delay
      Future.delayed(const Duration(milliseconds: 800), () {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder:
                (context, animation, secondaryAnimation) =>
                    MainNavigationPage(),
            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map filling the whole screen
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: lebanonRegions[selectedRegion]!,
              initialZoom: 10,
              minZoom: 7,
              maxZoom: 18,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.vote_app',
              ),
              MarkerLayer(
                markers:
                    lebanonRegions.entries.map((entry) {
                      final isSelected = entry.key == selectedRegion;
                      return Marker(
                        point: entry.value,
                        width: 60,
                        height: 60,
                        alignment: Alignment.center,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(
                            begin: 0.7,
                            end: isSelected ? 1.2 : 0.9,
                          ),
                          duration: const Duration(milliseconds: 300),
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value,
                              child: Container(
                                decoration: BoxDecoration(
                                  color:
                                      isSelected
                                          ? Colors.redAccent.withOpacity(0.8)
                                          : Colors.blue.withOpacity(0.8),
                                  shape: BoxShape.circle,
                                  boxShadow:
                                      isSelected
                                          ? [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 8,
                                              spreadRadius: 2,
                                            ),
                                          ]
                                          : null,
                                ),
                                padding: const EdgeInsets.all(8),
                                child: Icon(
                                  regionIcons[entry.key] ?? Icons.location_on,
                                  color: Colors.white,
                                  size: isSelected ? 24 : 20,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),

          // Gradient overlay at the top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 160,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                ),
              ),
            ),
          ),

          // App bar content
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBar(
              title: FadeTransition(
                opacity: _animation,
                child: const Text(
                  'اختر منطقتك',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
          ),

          // Region selection panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(_animation),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      offset: const Offset(0, -4),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 12),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                      child: Text(
                        'اختيار المنطقة',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: selectedRegion,
                          icon: const Icon(Icons.keyboard_arrow_down_rounded),
                          decoration: InputDecoration(
                            labelText: 'المنطقة',
                            labelStyle: TextStyle(
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey.shade200,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: AppColors.primaryColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                          onChanged: (value) {
                            if (value != null) _onRegionSelected(value);
                          },
                          items:
                              lebanonRegions.keys.map((region) {
                                return DropdownMenuItem(
                                  value: region,
                                  child: Row(
                                    children: [
                                      Icon(
                                        regionIcons[region] ??
                                            Icons.location_on,
                                        color: AppColors.primaryColor,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        region,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                          dropdownColor: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              _isLoading
                                  ? null
                                  : () => _onRegionSelected(selectedRegion),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                          ),
                          child:
                              _isLoading
                                  ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                  : const Text(
                                    'تأكيد',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),

          // Loading overlay
          if (_isLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          'جارٍ التحميل...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ],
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
