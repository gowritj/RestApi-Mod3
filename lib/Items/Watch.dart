import 'package:flutter/material.dart';

class WatchSection extends StatefulWidget {
  const WatchSection({super.key});

  @override
  State<WatchSection> createState() => _WatchSectionState();
}

class _WatchSectionState extends State<WatchSection> {
  final List<String> images = [
    "https://i.pinimg.com/736x/4d/cb/fc/4dcbfc134457b64e98e963a0ee2e80be.jpg",
    "https://i.pinimg.com/1200x/c1/8e/fa/c18efade11ca2a169dbb867111bc4820.jpg",
    "https://i.pinimg.com/736x/c6/c4/f1/c6c4f1057bc35bd649863c81fe40908a.jpg",
    "https://i.pinimg.com/736x/c6/c4/f1/c6c4f1057bc35bd649863c81fe40908a.jpg",
    "https://i.pinimg.com/736x/a6/13/f7/a613f73509d4a95e11758f34d8bee8cc.jpg",
    "https://i.pinimg.com/736x/e9/d5/47/e9d5478eb4fe3e2489ddd78428afef98.jpg"
  ];

  final List<String> prices = ["\$200", "\$150", "\$100", "\$250", "\$180", "\$220"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Watch Section"),
      ),
       body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      images[index],
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 8),

                  // Text
                  Text(
                    "Price: ${prices[index]}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),

                  // Buttons row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Added to cart")));
                        },
                        child: Text("Add"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Removed from cart")));
                        },
                        child: Text("Remove"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}