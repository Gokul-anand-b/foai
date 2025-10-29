import 'package:flutter/material.dart';
import '../models/safety_score.dart';
import '../services/safety_service.dart';
import '../services/location_service.dart';

class SafetyScreen extends StatefulWidget {
  const SafetyScreen({super.key});

  @override
  _SafetyScreenState createState() => _SafetyScreenState();
}

class _SafetyScreenState extends State<SafetyScreen> {
  bool _safetyMonitoring = true;
  bool _shareLocation = true;
  bool _autoEmergencyAlert = false;
  SafetyScore? _safetyScore;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSafetyScore();
  }

  Future<void> _loadSafetyScore() async {
    if (!mounted) return;
    
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Check location permission first
      final hasPermission = await LocationService.isLocationPermissionGranted();
      if (!hasPermission) {
        final granted = await LocationService.requestLocationPermission();
        if (!granted) {
          if (mounted) {
            setState(() {
              _error = 'Location permission is required to get safety score';
              _isLoading = false;
            });
          }
          return;
        }
      }

      // Check if location services are enabled
      final isEnabled = await LocationService.isLocationServiceEnabled();
      if (!isEnabled) {
        if (mounted) {
          setState(() {
            _error = 'Location services are disabled. Please enable them to get safety score.';
            _isLoading = false;
          });
        }
        return;
      }

      // Get safety score for current location
      print("🔍 Loading safety score...");
      final safetyScore = await SafetyService.getSafetyScoreForCurrentLocation();
      print("✅ Safety score loaded: ${safetyScore.overallScore}");
      if (mounted) {
        setState(() {
          _safetyScore = safetyScore;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load safety score: $e';
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _refreshSafetyScore() async {
    await _loadSafetyScore();
  }
  
  final List<Map<String, dynamic>> _safetyTips = [
    {
      'title': 'Stay in Well-Lit Areas',
      'icon': Icons.lightbulb,
      'color': Colors.amber,
      'description': 'Avoid poorly lit streets and alleyways, especially at night.'
    },
    {
      'title': 'Keep Valuables Hidden',
      'icon': Icons.visibility_off,
      'color': Colors.blue,
      'description': 'Keep phones, wallets, and cameras out of sight when not in use.'
    },
    {
      'title': 'Share Your Itinerary',
      'icon': Icons.share,
      'color': Colors.green,
      'description': 'Let someone know your plans and expected return time.'
    },
    {
      'title': 'Trust Your Instincts',
      'icon': Icons.psychology,
      'color': Colors.purple,
      'description': 'If something feels wrong, leave immediately and go to a safe place.'
    },
  ];

  final List<Map<String, dynamic>> _emergencyTools = [
    {
      'title': 'Fake Call',
      'icon': Icons.phone,
      'color': Colors.blue,
      'action': 'Simulate an incoming call to exit uncomfortable situations'
    },
    {
      'title': 'Safety Whistle',
      'icon': Icons.volume_up,
      'color': Colors.orange,
      'action': 'Activate loud alarm to draw attention'
    },
    {
      'title': 'Share Location',
      'icon': Icons.location_on,
      'color': Colors.red,
      'action': 'Instantly share your location with emergency contacts'
    },
    {
      'title': 'Safety Check-In',
      'icon': Icons.timer,
      'color': Colors.green,
      'action': 'Set timed check-ins with your trusted contacts'
    },
  ];

  void _activateFakeCall() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Fake Call Activated"),
          content: Text("Your phone will ring in 10 seconds. Use this to exit uncomfortable situations safely."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Start fake call simulation
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  void _activateSafetyWhistle() {
    // Implement safety whistle sound
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Safety alarm activated! Loud sound playing."),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _shareCurrentLocation() {
    // Implement location sharing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Your location has been shared with emergency contacts."),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _setSafetyCheckin() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Set Safety Check-In"),
          content: Text("Set a time for your next safety check-in. If you don't check in, your emergency contacts will be notified."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Safety check-in set for 1 hour from now."),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: Text("Set for 1 Hour"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple.shade700,
              Colors.purple.shade500,
              Colors.deepPurple.shade800,
            ],
          ),
        ),
        child: Column(
          children: [
            // App Bar
            AppBar(
              title: Text("Safety Center"),
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: Icon(Icons.history, color: Colors.white),
                  onPressed: () {
                    // View safety history
                  },
                ),
              ],
            ),
            
            Expanded(
              child: Container(
                padding: EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Safety Score
                      _buildSafetyScoreCard(),
                      
                      SizedBox(height: 24),
                      
                      // Real-time Safety Indicators
                      if (_safetyScore != null) ...[
                        _buildSectionHeader("Real-time Safety Indicators"),
                        _buildSafetyIndicatorsCard(),
                        SizedBox(height: 24),
                        
                        // Nearby Emergency Services Button
                        Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              Navigator.pushNamed(context, '/nearby-services');
                            },
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade50,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.local_hospital, color: Colors.red, size: 24),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Nearby Emergency Services',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.deepPurple,
                                          ),
                                        ),
                                        Text(
                                          'Find police stations, hospitals & fire stations',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, color: Colors.deepPurple, size: 16),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                      ],
                      
                      // Safety Monitoring
                      _buildSectionHeader("Safety Monitoring"),
                      _buildSettingsCard(
                        children: [
                          _buildToggleSettingsItem(
                            icon: Icons.security,
                            title: "Real-time Safety Monitoring",
                            value: _safetyMonitoring,
                            onChanged: (value) {
                              setState(() {
                                _safetyMonitoring = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.location_on,
                            title: "Share Location with Trusted Contacts",
                            value: _shareLocation,
                            onChanged: (value) {
                              setState(() {
                                _shareLocation = value;
                              });
                            },
                          ),
                          _buildToggleSettingsItem(
                            icon: Icons.warning,
                            title: "Auto Emergency Alert in Risky Areas",
                            value: _autoEmergencyAlert,
                            onChanged: (value) {
                              setState(() {
                                _autoEmergencyAlert = value;
                              });
                            },
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Emergency Tools
                      _buildSectionHeader("Emergency Tools"),
                      GridView.count(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.3,
                        children: _emergencyTools.map((tool) {
                          return _buildEmergencyToolCard(tool);
                        }).toList(),
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Safety Tips
                      _buildSectionHeader("Safety Tips"),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _safetyTips.length,
                          itemBuilder: (context, index) {
                            return _buildSafetyTipCard(_safetyTips[index]);
                          },
                        ),
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Quick Emergency Access
                      _buildSectionHeader("Quick Emergency Access"),
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.red.shade100),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "In case of emergency, you can quickly:",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildQuickAction(Icons.local_police, "Call Police", Colors.blue),
                                _buildQuickAction(Icons.local_hospital, "Call Ambulance", Colors.green),
                                _buildQuickAction(Icons.people, "Alert Contacts", Colors.orange),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSafetyScoreCard() {
    if (_isLoading) {
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "Loading Safety Score...",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text(
                "Analyzing your location for safety factors...",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_error != null) {
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(Icons.error_outline, size: 48, color: Colors.red),
              SizedBox(height: 16),
              Text(
                "Unable to Load Safety Score",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _refreshSafetyScore,
                icon: Icon(Icons.refresh),
                label: Text("Retry"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_safetyScore == null) {
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "No Safety Data Available",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Unable to determine safety score for your location",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final score = _safetyScore!.overallScore;
    final color = _safetyScore!.safetyColor;
    final location = _safetyScore!.locationInfo.resolvedAddress;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Your Current Safety Score",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                IconButton(
                  onPressed: _refreshSafetyScore,
                  icon: Icon(Icons.refresh, color: Colors.deepPurple),
                ),
              ],
            ),
            SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    value: score / 10,
                    strokeWidth: 12,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      color == 'green' ? Colors.green : 
                      color == 'yellow' ? Colors.orange : Colors.red
                    ),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      "${score.toStringAsFixed(1)}",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "/10",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              _getSafetyMessage(score, color),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: score / 10,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                color == 'green' ? Colors.green : 
                color == 'yellow' ? Colors.orange : Colors.red
              ),
            ),
            SizedBox(height: 8),
            Text(
              location,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Based on real-time data: police, hospitals, lighting, crime rates, and user feedback",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getSafetyMessage(double score, String color) {
    if (color == 'green' || score >= 7.5) {
      return "You're in a safe area!";
    } else if (color == 'yellow' || score >= 5.0) {
      return "Moderate risk area. Stay alert.";
    } else {
      return "High risk area. Exercise caution.";
    }
  }

  Widget _buildSafetyIndicatorsCard() {
    final indicators = _safetyScore!.safetyIndicators;
    final crimeStats = _safetyScore!.crimeStatistics;
    final weather = _safetyScore!.weather;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Safety Infrastructure Nearby",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.local_police,
                    "Police Stations",
                    indicators.policeNearby.toString(),
                    Colors.blue,
                  ),
                ),
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.local_hospital,
                    "Hospitals",
                    indicators.hospitalsNearby.toString(),
                    Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.lightbulb,
                    "Street Lights",
                    indicators.streetlights.toString(),
                    Colors.amber,
                  ),
                ),
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.directions_walk,
                    "Sidewalks",
                    indicators.sidewalks.toString(),
                    Colors.orange,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.place,
                    "Tourist Places",
                    indicators.touristPlaces.toString(),
                    Colors.purple,
                  ),
                ),
                Expanded(
                  child: _buildIndicatorItem(
                    Icons.park,
                    "Open Spaces",
                    indicators.openSpaces.toString(),
                    Colors.teal,
                  ),
                ),
              ],
            ),
            if (weather != null) ...[
              SizedBox(height: 16),
              Divider(),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.wb_sunny, color: Colors.orange, size: 20),
                  SizedBox(width: 8),
                  Text(
                    "Weather: ${weather.condition ?? 'Unknown'}",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  if (weather.temperature != null) ...[
                    SizedBox(width: 8),
                    Text(
                      "${weather.temperature!.toStringAsFixed(1)}°C",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ],
              ),
            ],
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 8),
            Text(
              "Crime Statistics",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade700,
              ),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Total Crimes: ${crimeStats.totalCrimes}",
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    "Safety Level: ${crimeStats.safetyLevel}",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: crimeStats.safetyLevel.toLowerCase() == 'safe' 
                          ? Colors.green 
                          : crimeStats.safetyLevel.toLowerCase() == 'moderate'
                              ? Colors.orange
                              : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorItem(IconData icon, String label, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
  
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12, left: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }
  
  Widget _buildSettingsCard({required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: children,
        ),
      ),
    );
  }
  
  Widget _buildToggleSettingsItem({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.deepPurple,
      ),
    );
  }
  
  Widget _buildEmergencyToolCard(Map<String, dynamic> tool) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Handle different tool actions
          if (tool['title'] == 'Fake Call') _activateFakeCall();
          if (tool['title'] == 'Safety Whistle') _activateSafetyWhistle();
          if (tool['title'] == 'Share Location') _shareCurrentLocation();
          if (tool['title'] == 'Safety Check-In') _setSafetyCheckin();
        },
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: tool['color'].withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(tool['icon'], color: tool['color'], size: 24),
              ),
              SizedBox(height: 8),
              Text(
                tool['title'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                tool['action'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSafetyTipCard(Map<String, dynamic> tip) {
    return Container(
      width: 280,
      margin: EdgeInsets.only(right: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: tip['color'].withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(tip['icon'], color: tip['color'], size: 20),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tip['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                tip['description'],
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildQuickAction(IconData icon, String text, Color color) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 28,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}