import 'package:flutter/material.dart';
import 'screens/map_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/info_page.dart';


void main() {
runApp(const FavoritePlacesApp());
}


class FavoritePlacesApp extends StatelessWidget {
const FavoritePlacesApp({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Favorite Places',
theme: ThemeData(primarySwatch: Colors.blue),
home: const MainTabs(),
);
}
}


class MainTabs extends StatefulWidget {
const MainTabs({Key? key}) : super(key: key);


@override
State<MainTabs> createState() => _MainTabsState();
}


class _MainTabsState extends State<MainTabs> with SingleTickerProviderStateMixin {
late TabController _tabController;


@override
void initState() {
super.initState();
_tabController = TabController(length: 3, vsync: this);
}


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Favorite Places'),
bottom: TabBar(
controller: _tabController,
tabs: const [
Tab(icon: Icon(Icons.map), text: 'Map'),
Tab(icon: Icon(Icons.favorite), text: 'Favorites'),
Tab(icon: Icon(Icons.info), text: 'Info'),
],
),
),
body: TabBarView(
controller: _tabController,
children: const [
MapScreen(),
FavoritePlacesScreen(),
InfoPage(),
],
),
);
}
}