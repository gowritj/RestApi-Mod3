import 'package:flutter/material.dart';
import 'package:module/Items/Bag.dart';
import 'package:module/Items/Cap.dart';
import 'package:module/Items/Shoes.dart';
import 'package:module/Items/Watch.dart';
import 'package:module/Items/dress.dart';

class Components extends StatefulWidget {
  const Components({super.key});

  @override
  State<Components> createState() => _ComponentsState();
}

class _ComponentsState extends State<Components> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140, 
      
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DressSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/736x/73/64/7a/73647a7fe10bcf088ca2982496b17fc5.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Dresses",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        ),
        
            Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WatchSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/1200x/0e/9b/15/0e9b15b44f38b9a10bc49e30087b31fa.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Watches",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ShoesSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/1200x/d1/1d/d9/d11dd992380c0c7cf84b0cb42d57e693.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Shoes",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CapSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/1200x/e0/bd/2f/e0bd2fb7e82af3a51ad06bc9831f925b.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Caps",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BagSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/736x/92/85/eb/9285eb384db9684463f90bf719009b34.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Bags",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        ),Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white, // background color for container
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WatchSection()),
        );
            },
            child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              "https://i.pinimg.com/1200x/7c/2c/c2/7c2cc2d46f49b1b536c69b7b42c69539.jpg",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Accessories",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
            ),
          ),
        )
        
        
          ],
        ),
      ),
      
    );
  }
}
