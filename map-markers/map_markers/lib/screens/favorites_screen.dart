import 'package:flutter/material.dart';
import '../models/favorite_place.dart';
import '../services/storage.dart';


class FavoritePlacesScreen extends StatefulWidget {
const FavoritePlacesScreen({Key? key}) : super(key: key);


@override
State<FavoritePlacesScreen> createState() => _FavoritePlacesScreenState();
}


class _FavoritePlacesScreenState extends State<FavoritePlacesScreen> {
List<FavoritePlace> _places = [];


@override
void initState() {
super.initState();
_load();
}


Future<void> _load() async {
final list = await Storage.load();
setState(() => _places = list);
}


Future<void> _delete(String id) async {
_places.removeWhere((e) => e.id == id);
await Storage.save(_places);
setState(() {});
}


@override
Widget build(BuildContext context) {
return ListView.builder(
itemCount: _places.length,
itemBuilder: (context, i) {
final p = _places[i];
return Dismissible(
key: Key(p.id),
direction: DismissDirection.startToEnd,
onDismissed: (_) => _delete(p.id),
background: Container(color: Colors.red, child: const Icon(Icons.delete, color: Colors.white)),
child: ListTile(
title: Text(p.title),
subtitle: Text('Lat: ${p.lat}, Lng: ${p.lng}'),
),
);
},
);
}
}