import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../widgets/movie_list_tile.dart';
import 'movie_details_page.dart';

class MoviesHomePage extends StatefulWidget {
  const MoviesHomePage({super.key});

  @override
  State<MoviesHomePage> createState() => _MoviesHomePageState();
}

class _MoviesHomePageState extends State<MoviesHomePage> {
  late Future<List<Movie>> _moviesFuture;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _moviesFuture = MovieService.loadMovies();
  }

  List<Movie> _filterMovies(List<Movie> movies, String q) {
    if (q.isEmpty) return movies;
    final ql = q.toLowerCase();
    return movies.where((m) => m.title.toLowerCase().contains(ql)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Rated Movies'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search movies by title',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Movie>>(
              future: _moviesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No movies found in JSON.'));
                }

                final movies = _filterMovies(snapshot.data!, _search);
                if (movies.isEmpty) {
                  return const Center(child: Text('No matches for that search.'));
                }

                return GlowingOverscrollIndicator(
                  axisDirection: AxisDirection.down,
                  color: Theme.of(context).colorScheme.primary,
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];
                      return MovieListTile(
                        movie: movie,
                        onTap: () => Navigator.of(context).push(_createRoute(movie)),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Route _createRoute(Movie movie) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          MovieDetailsPage(movie: movie),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnim =
            Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
                .animate(animation);
        final fade = Tween<double>(begin: 0.0, end: 1.0).animate(animation);
        return SlideTransition(
          position: offsetAnim,
          child: FadeTransition(opacity: fade, child: child),
        );
      },
    );
  }
}
