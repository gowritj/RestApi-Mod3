import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://www.pngall.com/wp-content/uploads/5/Profile-PNG-File.png',
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Gowri T J',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text("My payments", style: TextStyle(fontSize: 18)),
              SizedBox(height: 5),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2334125251/display_1500/stock-vector-kerala-india-upi-icon-upi-logo-unified-payments-interface-2334125251.jpg",
                  ),
                ),
                title: Text('UPI and Bank Details'),
                onTap: () {},
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Payment And Refund'),
                onTap: () {},
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Pay Later'),
                onTap: () {},
              ),
              SizedBox(height: 10),
              Text('My Activity', style: TextStyle(fontSize: 18)),
              SizedBox(height: 5),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Chnage Language'),
                onTap: () {},
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Whishlisted Products'),
                onTap: () {},
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Shared Products'),
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://www.shutterstock.com/shutterstock/photos/2318626675/display_1500/stock-vector-vector-black-icon-for-upi-2318626675.jpg",
                  ),
                ),
                title: Text('Followed Shops'),
                onTap: () {},
              ),
              Row(
                children: [
                  ElevatedButton(onPressed: () {
                    
                  }, 
                  child: Icon(Icons.logout)),
                  SizedBox(width: 10,),
                  Text("LOGOUT",style:TextStyle(fontSize: 18,color: Colors.red)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
