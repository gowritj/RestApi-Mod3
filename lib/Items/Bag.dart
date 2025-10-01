import 'package:flutter/material.dart';

class BagSection extends StatefulWidget {
  const BagSection({super.key});

  @override
  State<BagSection> createState() => _BagSectionState();
}

class _BagSectionState extends State<BagSection> {
  final List<String> images = [
    "https://i.pinimg.com/736x/92/85/eb/9285eb384db9684463f90bf719009b34.jpg",
    "https://i.pinimg.com/736x/0e/dc/85/0edc857f0d237b0ff428cec76aec3a7f.jpg",
    "https://i.pinimg.com/736x/ca/64/d9/ca64d90081b931c08f4c7129f766449a.jpg",
    "https://i.pinimg.com/736x/2b/7f/c5/2b7fc531ba8f1669827b815365042688.jpg",
    "https://i.pinimg.com/1200x/98/64/b8/9864b8887e5b2b0ac14ed65e3524c4d1.jpg",
    "https://i.pinimg.com/1200x/98/64/b8/9864b8887e5b2b0ac14ed65e3524c4d1.jpg"
  ];

  final List<String> prices = ["\$200", "\$150", "\$100", "\$250", "\$180", "\$220"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bag Section"),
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