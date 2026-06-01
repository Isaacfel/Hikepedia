import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // To open Google Maps

class TrailDetailScreen extends StatelessWidget {
  // Variables to hold all of the data from the home screen
  final String trailName;
  final String imagePath;
  final String distance;
  final String elevation;
  final String difficulty;
  final String time;
  final String description;
  final String mapUrl;

  // Constructor which requires all data to be provided when the screen is created
  const TrailDetailScreen({
    super.key,
    required this.trailName,
    required this.imagePath,
    required this.distance,
    required this.elevation,
    required this.difficulty,
    required this.time,
    required this.description,
    required this.mapUrl,
  });


  Future<void> _launchURL(String urlString) async { // To open the home screen links
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D2D2D),
      extendBodyBehindAppBar: true, // Allows hero image to go build the top app bar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Makes app bar invisible so only the back button shows
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context), // Destroys this screen and goes back to the home page
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(color: Colors.grey[800]),
              ),
            ),

            Padding( // Main content
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(trailName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 24),

                  // Key information box
                  const Text("Key Info Box", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row( // Arranges the items horizontally
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildInfoItem(Icons.straighten, "Distance", distance),
                        _buildInfoItem(Icons.show_chart, "Elevation", elevation),
                        _buildInfoItem(Icons.terrain, "Difficulty", difficulty),
                        _buildInfoItem(Icons.access_time, "Time", time),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  const Text("Description", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.white70),
                  ),

                  const SizedBox(height: 40),

                  // For the Get Directions Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(mapUrl),
                      icon: const Icon(Icons.map, color: Colors.black),
                      label: const Text(
                          "Get Directions",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget which creates the columns for Distance, Elevation etc.
  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.cyan, size: 28), // The icon ( ruler, graph, clock, etc.)
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12), overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}