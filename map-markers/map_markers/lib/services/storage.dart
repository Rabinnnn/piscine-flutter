import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/favorite_place.dart';


class Storage {
static const _key = 'favorite_places_v1';


static Future<List<FavoritePlace>> load() async {
final sp = await SharedPreferences.getInstance();
final s = sp.getString(_key);
if (s == null || s.isEmpty) return [];
final List decoded = jsonDecode(s);
return decoded.map((e) => FavoritePlace.fromJson(e)).toList();
}


static Future<void> save(List<FavoritePlace> places) async {
final sp = await SharedPreferences.getInstance();
final s = jsonEncode(places.map((p) => p.toJson()).toList());
await sp.setString(_key, s);
}
}