import 'package:flutter/material.dart';

class DressSection extends StatefulWidget {
  @override
  State<DressSection> createState() => _DressSectionState();
}

class _DressSectionState extends State<DressSection> {
  final List<String> images = [
    "https://i.pinimg.com/736x/b4/6e/ce/b46ece5b206d08d9d6f54252cb8e6434.jpg",
    "https://i.pinimg.com/1200x/cb/fa/8b/cbfa8b2742cd5a7dd931f25c5ac35923.jpg",
    "https://i.pinimg.com/1200x/29/e2/4e/29e24e1f82e4282bf727a36795e78608.jpg",
    "https://i.pinimg.com/1200x/2b/05/d9/2b05d91b4b71f3a3cc52a0692f59c5b0.jpg",
    "https://i.pinimg.com/736x/72/1c/0d/721c0d67ebea442b98cfd520c75228ca.jpg",
    "https://i.pinimg.com/736x/39/d8/63/39d863fd4d42096d503c32d3e0dbdf5c.jpg"
  ];

  final List<String> prices = ["\$200", "\$150", "\$100", "\$250", "\$180", "\$220"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dress Section")),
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


