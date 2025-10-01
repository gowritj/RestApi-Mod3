import 'package:flutter/material.dart';

class ShoesSection extends StatefulWidget {
  const ShoesSection({super.key});

  @override
  State<ShoesSection> createState() => _ShoesSectionState();
}

class _ShoesSectionState extends State<ShoesSection> {
  final List<String> images = [
    "https://i.pinimg.com/736x/6e/e3/fc/6ee3fc8f5e90245b1a52392df8d2bc05.jpg",
    "https://i.pinimg.com/736x/6c/cc/73/6ccc739b0b82618a9765ef434ae7ee98.jpg",
    "https://i.pinimg.com/1200x/bc/17/1d/bc171d5c6f308991dbe60987218f79b4.jpg",
    "https://www.warasibe.com/cdn/shop/files/968e419d54cc2abe5347669c07395478.jpg?v=1748086238",
    "https://i.pinimg.com/1200x/2f/48/a6/2f48a65cdfdffbd21c53016e939360e1.jpg",
    "https://i.pinimg.com/736x/99/61/ee/9961eebf33ac4bd62ee4c12f0472e3f6.jpg"
  ];

  final List<String> prices = ["\$200", "\$150", "\$100", "\$250", "\$180", "\$220"];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shoes Section"),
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