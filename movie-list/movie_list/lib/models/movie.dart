class Movie {
final String genre;
final String imdbRating;
final String title;
final String poster;
final String year;
final String actors;
final String plot;
final String runtime;


Movie({
required this.genre,
required this.imdbRating,
required this.title,
required this.poster,
required this.year,
required this.actors,
required this.plot,
required this.runtime,
});


factory Movie.fromJson(Map<String, dynamic> json) {
return Movie(
genre: (json['Genre'] ?? json['genre'] ?? '') as String,
imdbRating: (json['imdbRating'] ?? json['imdbRating'] ?? '0') as String,
title: (json['Title'] ?? json['title'] ?? '') as String,
poster: (json['Poster'] ?? json['poster'] ?? '') as String,
year: (json['Year'] ?? json['year'] ?? '') as String,
actors: (json['Actors'] ?? json['actors'] ?? '') as String,
plot: (json['Plot'] ?? json['plot'] ?? '') as String,
runtime: (json['Runtime'] ?? json['runtime'] ?? '') as String,
);
}
}