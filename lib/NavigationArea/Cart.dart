import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  int cartCount = 0; // Track quantity in cart

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔹 Product Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    // 🔹 Product Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        height: 200, // reduced size
                        width: double.infinity,
                        child: Image.network(
                          "https://i.pinimg.com/736x/72/1b/7a/721b7ace987f64cab82d511b7837a8cc.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // 🔹 Product Price
                    const Text(
                      "Price: ₹20,000",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    // 🔹 Add / Remove Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              cartCount++;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Item added to cart")),
                            );
                          },
                          icon: const Icon(Icons.add_circle, color: Colors.green, size: 30),
                        ),
                        Text(
                          "$cartCount",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          onPressed: () {
                            if (cartCount > 0) {
                              setState(() {
                                cartCount--;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Item removed from cart")),
                              );
                            }
                          },
                          icon: const Icon(Icons.remove_circle, color: Colors.red, size: 30),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
            Container(
              height: 200,
              width:400,
              decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                
                
              ),
              child:Column(children:[ Text('Total MRP:             ₹20,000\nDelivery Fee:          ₹100\nPlatform and:        ₹23 \nEvent  Fee\n '),
              Text('Total Amount:₹20,123',style: TextStyle(fontWeight: FontWeight.bold),)],
            )
      ),
      ElevatedButton(
  onPressed: () {},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.pink, // button background color
    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15), // optional
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // rounded corners
    ),
  ),
  child: Text(
    'Place Order',
    style: TextStyle(
      fontSize: 18,
      color: Colors.white, // text color
    ),
  ),
),
          ]
        ),
      ),
    );
  }
}
