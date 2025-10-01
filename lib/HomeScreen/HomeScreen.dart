import 'package:flutter/material.dart';
import 'package:module/HomeScreen/Container.dart';
import 'package:module/Items/Bag.dart';
import 'package:module/Items/Cap.dart';
import 'package:module/Items/Shoes.dart';
import 'package:module/Items/Watch.dart';
import 'package:module/Items/dress.dart';
import 'package:module/components/Components.dart';
import 'package:module/components/GridComponent.dart';
import 'package:module/NavigationArea/Cart.dart';
import 'package:module/NavigationArea/Favourites.dart';
import 'package:module/NavigationArea/Profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
final Map<String, Widget> _sections = {
  "dress": DressSection(),
  "dresses": DressSection(),
  "watch": WatchSection(),
  "watches": WatchSection(),
  "shoes": ShoesSection(),
  "bag": BagSection(),
  "bags": BagSection(),
  "cap": CapSection(),
  "caps": CapSection(),
};

  void _navigateToSection(String query) {
  query = query.toLowerCase().trim();

  if (_sections.containsKey(query)) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => _sections[query]!),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("No section found for '$query'")),
    );
  }
}

  int currentIndex = 0;

  final List<String> items = [
    "https://i.pinimg.com/736x/72/1b/7a/721b7ace987f64cab82d511b7837a8cc.jpg",
    "https://i.pinimg.com/1200x/2c/1b/65/2c1b651f544f81e831d5014652f3fd74.jpg",
    "https://i.pinimg.com/1200x/dd/73/69/dd7369c9b2ffacd93d73f4f78ce085a5.jpg",
    "https://i.pinimg.com/736x/72/1b/7a/721b7ace987f64cab82d511b7837a8cc.jpg",
  ];
  final List<String>price=['20,000','10,000','1000','70,000'];
  List<String> favourites = [];

  void toggleFavourite(String item) {
    setState(() {
      if (favourites.contains(item)) {
        favourites.remove(item);
      } else {
        favourites.add(item);
      }
    });
  }

  late final List<Widget> Screens;

  @override
  void initState() {
    super.initState();
    Screens = [
      SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child:TextField(
  controller: _searchController,
  decoration: InputDecoration(
    hintText: 'Search',
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    suffixIcon: IconButton(
      icon: Icon(Icons.search),
      onPressed: () {
        FocusScope.of(context).unfocus();
        _navigateToSection(_searchController.text);
      },
    ),
  ),
  onSubmitted: (value) {
    FocusScope.of(context).unfocus();
    _navigateToSection(value);
  },
),
                  ),
                  SizedBox(width: 10),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.notifications),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ContainerPortion(),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "See more",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.yellow.shade800,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Components(),
              SizedBox(height: 20),
              Text(
                "Popular Items",
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              
              GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return ItemCard(
        imageUrl: items[index],
        price: price[index],
        isFavorite: favourites.contains(items[index]),
        onFavoriteToggle: () => toggleFavourite(items[index]),
            );
          },
        ),
        
              
            ],
          ),
        ),
      ),
      FavoritesScreen(favourites: favourites),
      Cart(),
      Profile(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (newSelectedIndex) {
          setState(() {
            currentIndex = newSelectedIndex;
          });
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourites'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
      ),
    );
  }
}
