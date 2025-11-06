import 'package:flutter/material.dart';

void main() {
  runApp(const BizzCardApp());
}

class BizzCardApp extends StatelessWidget {
  const BizzCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BizzCard',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('BizzCard'),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        body: const BizzCard(),
      ),
    );
  }
}

class BizzCard extends StatelessWidget {
  const BizzCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        elevation: 8,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile Image
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=3', // You can replace this with your image URL or AssetImage
                ),
              ),
              const SizedBox(height: 20),

              // Name
              const Text(
                'John Doe',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              // Age
              const Text(
                'Age: 25',
                style: TextStyle(
                  fontSize: 20,
                ),
              ),

              // Phone Number
              const Text(
                'Phone: +1 234 567 8901',
                style: TextStyle(
                  fontSize: 20,
                ),
              ),

              // Email
              const Text(
                'Email: johndoe@email.com',
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
