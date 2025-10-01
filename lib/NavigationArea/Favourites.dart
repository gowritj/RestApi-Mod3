
import 'package:flutter/material.dart';
class FavoritesScreen extends StatelessWidget {
  final List<String> favourites;

  const FavoritesScreen({super.key, required this.favourites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: favourites.isEmpty
          ? Center(child: Text("No favourites yet"))
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                return Image.network(favourites[index]);
              },
            ),
    );
  }
}
