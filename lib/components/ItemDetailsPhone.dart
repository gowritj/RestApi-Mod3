import 'package:flutter/material.dart';

class PhoneDtails extends StatefulWidget {
  const PhoneDtails({super.key});

  @override
  State<PhoneDtails> createState() => _PhoneDtailsState();
}

class _PhoneDtailsState extends State<PhoneDtails> {
  final List<String> images = [
    "https://i.pinimg.com/736x/72/1b/7a/721b7ace987f64cab82d511b7837a8cc.jpg",
    "https://i.pinimg.com/1200x/2c/1b/65/2c1b651f544f81e831d5014652f3fd74.jpg",
    "https://i.pinimg.com/1200x/dd/73/69/dd7369c9b2ffacd93d73f4f78ce085a5.jpg",
    "https://i.pinimg.com/736x/2a/33/ba/2a33ba37e82e41ccf2cb54aeb0f214d6.jpg",
    "https://i.pinimg.com/1200x/7e/8d/8b/7e8d8b76b2dc35499d07a4c02e1c19c2.jpg",
    "https://i.pinimg.com/1200x/6e/09/c7/6e09c74fbb2d5db45de66f1e14fdb6cc.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Details')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // fixed
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 300,
                width: double.infinity, // responsive
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                child: Image.network(
                  images[0],
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'iPhone 15 Mobile\nRs:100000/-   Buy Now',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.pink,
                    ),
                    child: const Text('BUY NOW'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.pink,
                    ),
                    child: const Text('ADD TO BAG'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true, // important when inside SingleChildScrollView / Column
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
