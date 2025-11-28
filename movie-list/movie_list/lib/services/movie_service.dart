

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/movie.dart';


class MovieService {
static Future<List<Movie>> loadMovies() async {
final jsonString = await rootBundle.loadString('assets/movies.json');
// print('Loaded JSON: ${jsonString.length} characters');

final data = json.decode(jsonString) as List<dynamic>;
final movies = data.map((e) => Movie.fromJson(e as Map<String, dynamic>)).toList();
// sort by descending rating
movies.sort((a, b) {
double ar = double.tryParse(a.imdbRating) ?? 0.0;
double br = double.tryParse(b.imdbRating) ?? 0.0;
return br.compareTo(ar);
});
return movies;
}
}