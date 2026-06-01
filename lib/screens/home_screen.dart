import 'package:flutter/material.dart'; // Standard UI widgets
import 'trail_detail_screen.dart'; // Import detail screen for navigation
import 'package:url_launcher/url_launcher.dart'; // Import tool to open website links

// Converts to StatefulWidget as the list will change when searching
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState(); // Creates an object which data can be altered
}

class _HomeScreenState extends State<HomeScreen> { //Allows user to scroll
  final ScrollController _scrollController = ScrollController();

  // Data List for every trail; Static
  final List<Map<String, String>> allTrails = const [
    {
      "name": "Cedar Ridge Preserve",
      "image": "assets/images/home_ceader_ridge.png.png",
      "distance": "9 miles",
      "elevation": "755 feet",
      "difficulty": "Medium",
      "time": "3-4 hours",
      "description": "Cedar Ridge Preserve is a 600-acre natural oasis just south of Dallas, featuring nearly 9 miles of hiking trails that wind through woodlands, wildflowers, and scenic overlooks.",
      "mapUrl": "https://www.google.com/maps/search/?api=1&query=Cedar+Ridge+Preserve+Dallas+TX",
    },
    {
      "name": "Cedar Hill State Park",
      "image": "assets/images/home_ceader_hill.png",
      "distance": "3-12 miles",
      "elevation": "Varies",
      "difficulty": "Medium",
      "time": "1-6 hours",
      "description": "The DORBA Trail at Cedar Hill State Park offers three interconnected loops winding through wooded hills, rocky terrain, and scenic lake views.",
      "mapUrl": "https://www.google.com/maps/search/?api=1&query=Cedar+Hill+State+Park+TX",
    },
    {
      "name": "Lost Oak Bike & Hike",
      "image": "assets/images/lost_oak_main.png",
      "distance": "9 miles",
      "elevation": "755 feet",
      "difficulty": "Medium",
      "time": "3-4 hours",
      "description": "A winding trail system through oak groves and open fields. Popular with mountain bikers and hikers looking for a less strenuous but scenic route.",
      "mapUrl": "https://www.google.com/maps/search/?api=1&query=Lost+Oak+Bike+and+Hike+Trail",
    },
    {
      "name": "Cleburne State Park",
      "image": "assets/images/home_cleburne_state.png",
      "distance": "13 miles",
      "elevation": "764 feet",
      "difficulty": "Medium",
      "time": "1-4 hours",
      "description": "Cleburne State Park is a peaceful escape centered around the spring-fed Cedar Lake, offering about 13 miles of hiking and biking trails.",
      "mapUrl": "https://www.google.com/maps/search/?api=1&query=Cleburne+State+Park+TX",
    },
  ];
// Data for the Gear
  final List<Map<String, String>> gearItems = const [
    {
      "name": "Hiking Boots",
      "image": "assets/images/boots.png",
      "url": "https://northsideusa.com/products/snohomish-hiker?srsltid=AfmBOorfEF7ly0-C939DqtLUYKaN2U25LIU-JNywhf4Yk4wWX9P2eMre"
    },
    {
      "name": "Teton Backpack",
      "image": "assets/images/backpack.png",
      "url": "https://tetongear.com/collections/backpacks/products/signal-65l-backpack-onyx"
    },
    {
      "name": "Nuataaq Bottle",
      "image": "assets/images/Hydroflask.png",
      "url": "https://www.nuataaq.com/products/carabiner-bottle-34-oz-dw?variant=46538593468665"
    },
    {
      "name": "Men's Coat",
      "image": "assets/images/Coat.png",
      "url": "https://www.walmart.com/ip/Beautiful-Giant-Polyester-Men-s-Coat-Long-Sleeves-Windbreaker-Hoodie-Jacket-for-Hiking-Trip/1628392935"
    },
  ];

  // Active data list, shrinks when parameters are put in
  List<Map<String, String>> displayedTrails = [];

  @override
  void initState() { // Runs one time after the screen loads
    super.initState();
    displayedTrails = List.from(allTrails); // Copies the trails into an active display
  }

  @override
  void dispose() { // Runs when the screen is close
    _scrollController.dispose(); // Cleans up scroll controller to prevent memory leaks
    super.dispose();
  }

  // Filter which runs every time user types a letter into the search bar
  void _runFilter(String enteredKeyword) {
    List<Map<String, String>> results = [];
    if (enteredKeyword.isEmpty) {
      results = List.from(allTrails); // If the search is empty, display everything
    } else {
      // Loops through all trails and keeps only the ones that match the keyword
      results = allTrails
          .where((trail) => trail["name"]!.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() { // Tells Flutter ro re-run build with new data
      displayedTrails = results; // Updates the active list
    });
  }

  // Code to open URLs
  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) { // Draws the UI
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hikeipedia", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton( // 'Home' button that scrolls to the top of page
            onPressed: () {
              _scrollController.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
            },
            child: const Text("Home", style: TextStyle(color: Colors.white)),
          ),
          TextButton( // "Hikes' button that will scroll down past the main page
            onPressed: () {
              _scrollController.animateTo(250, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
            },
            child: const Text("Hikes", style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
      body: SingleChildScrollView( // Allows the page to scroll
        controller: _scrollController, // Connects the "remote control" to the scroll view
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Aligns the headers to the left
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/home_image.png"), // Home page inserting main image
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack( // Layers the widgets onto each other
                alignment: Alignment.center,
                children: [
                  Container(color: Colors.black.withValues(alpha: 0.4)),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text( // Main Text line
                          "Find Your Next\nAdventure",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)
                      ),
                      const SizedBox(height: 20), // Optimize spacing
                      Container( // Recreated white shaped box from figma design
                        width: 300,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField( // The actual text field for input
                          onChanged: (value) => _runFilter(value), // Calls the filter function every keystroke
                          decoration: const InputDecoration(
                            icon: Icon(Icons.search, color: Colors.grey),
                            hintText: "Search",
                            hintStyle: TextStyle(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(color: Colors.black), // Makes types text black
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Local Favorites Near You Text
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Text("Local Favorites Near You", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            SizedBox( // Fixed height for the horizontal list
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal, // Scrolls left and right
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: displayedTrails.length,
                itemBuilder: (context, index) {
                  return _buildImageCard( // Builds the individual card
                    context,
                    displayedTrails[index]["name"]!,
                    displayedTrails[index]["image"]!,
                    140, // Width of the trail card
                  );
                },
              ),
            ),

            // GEAR SECTION same as above
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 32, 16, 16),
              child: Text("What You'll Need", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: gearItems.length,
                itemBuilder: (context, index) {
                  return _buildImageCard(
                    context,
                    gearItems[index]["name"]!,
                    gearItems[index]["image"]!,
                    110,
                    isGear: true,
                    url: gearItems[index]["url"],
                  );
                },
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Builds the reusable card widgets for the trails and gear.
  Widget _buildImageCard(BuildContext context, String title, String imagePath, double width, {bool isGear = false, String? url}) {
    return GestureDetector( // Detects when the card is tapped
      onTap: () {
        if (isGear && url != null) {
          _launchURL(url); // If gear, open the web browser
        } else if (!isGear) {
          // If it is a trail, find the details and navigate to detail screen
          final trailData = allTrails.firstWhere((trail) => trail["name"] == title);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TrailDetailScreen( // Creates a new screen passing all of the data
                trailName: title,
                imagePath: imagePath,
                distance: trailData["distance"]!,
                elevation: trailData["elevation"]!,
                difficulty: trailData["difficulty"]!,
                time: trailData["time"]!,
                description: trailData["description"]!,
                // NEW: PASS MAP URL
                mapUrl: trailData["mapUrl"]!,
              ),
            ),
          );
        }
      },
      child: Container( // The card itself
        width: width,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isGear ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    imagePath,
                    fit: isGear ? BoxFit.contain : BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(color: Colors.grey[800], child: const Icon(Icons.broken_image, color: Colors.white54)), // Just in case the image fails, it will go gray
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}