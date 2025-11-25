import 'package:flutter/material.dart';


class InfoPage extends StatelessWidget {
const InfoPage({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: ListView(
children: const [
Text('Favorite Places App', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
SizedBox(height: 12),
Text('Authors:', style: TextStyle(fontWeight: FontWeight.bold)),
Text('Alice Example – alice@example.com'),
Text('Bob Example – bob@example.com'),
SizedBox(height: 12),
Text('Year: 2025'),
],
),
);
}
}