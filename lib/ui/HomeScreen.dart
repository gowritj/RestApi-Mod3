import 'package:flutter/material.dart';
import 'package:module/provider/auth_provider.dart';
import 'package:module/ui/LoginScreen.dart';
import 'package:module/provider/cart_provider.dart';
import 'package:module/provider/product_provider.dart';
import 'package:module/ui/CartScreen.dart';
import 'package:module/ui/ProfileScreen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productProv = Provider.of<ProductProvider>(context);
    final cart = Provider.of<CartProvider>(context);
    final auth = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
            icon: const Icon(Icons.shopping_cart),
          ),
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: productProv.isLoading
            ? const Center(child: CircularProgressIndicator())
            : productProv.error != null
            ? Center(child: Text('Error: ${productProv.error}'))
            : ListView.builder(
                itemCount: productProv.products.length,
                itemBuilder: (context, index) {
                  final p = productProv.products[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: p.image != null
                          ? Image.network(
                              p.image!,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                            )
                          : CircleAvatar(child: Text('${p.id}')),
                      title: Text(p.title),
                      subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                      trailing: ElevatedButton(
                        onPressed: () {
                          cart.addToCart(p);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to cart')),
                          );
                        },
                        child: const Text('Add'),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
