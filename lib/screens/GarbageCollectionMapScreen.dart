import 'package:flutter/material.dart';

class GarbageCollectionMapScreen extends StatelessWidget {
  const GarbageCollectionMapScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fake map background
          Container(color: Colors.blue[50]),

          // Top Bar: Back, Title, Search
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Garbage Collection Map',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.search, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Truck info card
          Positioned(
            top: 120,
            left: 16,
            right: 16,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'General Waste Truck #GC-138',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('ETA to your location: ~15 minutes'),
                    Text('Current status: Moving along Main Street'),
                    SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text('Navigate'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Truck marker (with pointer)
          Positioned(
            top: 270,
            left: 80,
            child: Column(
              children: [
                Icon(Icons.local_shipping, color: Colors.yellow[800], size: 40),
                CustomPaint(size: Size(20, 10), painter: TrianglePainter()),
              ],
            ),
          ),

          // Center blue dot (Your location)
          Center(
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),

          // Zoom buttons & Center button
          Positioned(
            right: 16,
            top: 300,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoom_in',
                  mini: true,
                  onPressed: () {},
                  child: Icon(Icons.add),
                ),
                SizedBox(height: 8),
                FloatingActionButton(
                  heroTag: 'zoom_out',
                  mini: true,
                  onPressed: () {},
                  child: Icon(Icons.remove),
                ),
                SizedBox(height: 8),
                FloatingActionButton(
                  heroTag: 'center_location',
                  mini: true,
                  backgroundColor: Colors.blue,
                  onPressed: () {},
                  child: Icon(Icons.my_location),
                ),
              ],
            ),
          ),

          // Filter buttons
          Positioned(
            bottom: 90,
            left: 16,
            right: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FilterButton(text: 'General', isSelected: true),
                  FilterButton(text: 'Recyclables'),
                  FilterButton(text: 'Organic'),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Navbar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Map tab selected
        selectedItemColor: Colors.blue[900],
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (index) {
          if (index == 0) Navigator.pushNamed(context, '/home');
          if (index == 1) Navigator.pushNamed(context, '/events');
          if (index == 3) Navigator.pushNamed(context, '/profile');
          // if index == 2 => stay here
        },
      ),
    );
  }
}

// Triangle painter for truck pointer
class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint =
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Filter Button widget
class FilterButton extends StatelessWidget {
  final String text;
  final bool isSelected;

  const FilterButton({required this.text, this.isSelected = false, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow,
            foregroundColor: Colors.black,
          ),
          child: Text(text),
        )
        : OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Colors.blue),
            foregroundColor: Colors.blue,
          ),
          child: Text(text),
        );
  }
}
