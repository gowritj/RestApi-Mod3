import 'package:flutter/material.dart';

class CapSection extends StatefulWidget {
  const CapSection({super.key});

  @override
  State<CapSection> createState() => _CapSectionState();
}

class _CapSectionState extends State<CapSection> {
  final List<String> images = [
    "https://i.pinimg.com/1200x/a4/15/61/a415617218dc5273f8c2260d905cecd0.jpg",
    "https://i.pinimg.com/736x/8d/c5/6c/8dc56c20d3bbed858e22ec663af01277.jpg",
    "https://i.pinimg.com/1200x/aa/e9/f1/aae9f1efdfdb5b1c70af748d2d36a157.jpg",
    "https://i.pinimg.com/1200x/aa/e9/f1/aae9f1efdfdb5b1c70af748d2d36a157.jpg",
    "https://i.pinimg.com/1200x/83/96/d1/8396d1f97833603486c3cabe6bdf4a5f.jpg",
    "https://i.pinimg.com/1200x/c1/36/bb/c136bb0550f9087122a5e53980a252c3.jpg"
  ];

  final List<String> prices = ["\$200", "\$150", "\$100", "\$250", "\$180", "\$220"];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cap Section"),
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