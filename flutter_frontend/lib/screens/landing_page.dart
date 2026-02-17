import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../theme/fiumicello_theme.dart';
import 'menu_screen.dart'; // We'll create this next

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _handleFindRestaurant() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // 1. Check Service Status
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled. Please enable them.';
      }

      // 2. Request Permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied';
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        // Build a dialog to open settings?
        throw 'Location permissions are permanently denied. Please enable in settings.';
      }

      // 3. Get Position
      Position position = await Geolocator.getCurrentPosition();
      
      // 4. Mock "Nearest Restaurant" Logic
      // In a real app, send coordinates to backend API
      print("User location: ${position.latitude}, ${position.longitude}");
      
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MenuScreen(locationName: "Fiumicello Polanco")), 
        );
      }

    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
        
        // Show fallback manual selection or error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_errorMessage!), 
            backgroundColor: FiumicelloColors.error,
            action: SnackBarAction(
              label: 'Settings',
              onPressed: () => openAppSettings(),
              textColor: Colors.white,
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image (Mock) or Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  FiumicelloColors.turquoiseTyrrhenian.withOpacity(0.8),
                  FiumicelloColors.pineGreen,
                ],
              ),
            ),
          ),
          
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo / Title
                  Text(
                    'FIUMICELLO',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Trattoria',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  
                  const Spacer(),
                  
                  // Main Call to Action
                  if (_errorMessage != null)
                     Padding(
                       padding: const EdgeInsets.only(bottom: 20),
                       child: Text(
                         "We couldn't find you automatically.",
                         style: TextStyle(color: Colors.white70),
                       ),
                     ),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleFindRestaurant,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: FiumicelloColors.pineGreen,
                     ),
                      child: _isLoading 
                        ? const SizedBox(
                            height: 24, 
                            width: 24, 
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            'FIND NEAREST TABLE',
                            style: TextStyle(
                              fontSize: 16, 
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Manual Selection Fallback
                  TextButton(
                    onPressed: () {
                       Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const MenuScreen(locationName: "Manual Selection")), 
                      );
                    },
                    child: const Text(
                      'Select Location Manually',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                  
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
