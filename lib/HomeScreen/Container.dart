import 'package:flutter/material.dart';

class ContainerPortion extends StatefulWidget {
  const ContainerPortion({super.key});

  @override
  State<ContainerPortion> createState() => _ContainerPortionState();
}

class _ContainerPortionState extends State<ContainerPortion> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150, // Set height to constrain the row
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
              width: 350, // Set width for horizontal stacking
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https://www.shutterstock.com/shutterstock/photos/2056851836/display_1500/stock-vector-creative-end-of-the-season-sale-background-d-smartphone-standing-on-podium-with-other-shopping-2056851836.jpg"),
                  fit: BoxFit.cover,
                ),
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(width: 16),
            Container(
              width: 350,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https://www.shutterstock.com/shutterstock/photos/2153253475/display_1500/stock-photo-elegant-gentleman-s-watch-made-in-photographic-studio-2153253475.jpg"),
                  fit: BoxFit.cover,
                ),
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(width: 16),
            Container(
              width: 350,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https://www.shutterstock.com/shutterstock/photos/487646614/display_1500/stock-vector-sale-banner-template-design-487646614.jpg"),
                  fit: BoxFit.cover,
                ),
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}