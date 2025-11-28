import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieDetailsPage extends StatelessWidget {
  final Movie movie;

  const MovieDetailsPage({required this.movie, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Hero(
                  tag: 'poster:${movie.title}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 220,
                      height: 330,
                      child: movie.poster.isNotEmpty
                          ? Image.network(
                              movie.poster,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => _posterPlaceholder(),
                            )
                          : _posterPlaceholder(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(movie.title,
                        style: Theme.of(context).textTheme.titleLarge),
                  ),
                  Column(children: [
                    const Icon(Icons.star, size: 22),
                    Text(movie.imdbRating),
                  ])
                ],
              ),
              const SizedBox(height: 12),
              _infoRow('Year', movie.year),
              _infoRow('Genre', movie.genre),
              _infoRow('Runtime', movie.runtime),
              _infoRow('Actors', movie.actors),
              const SizedBox(height: 12),
              const Text('Plot', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(movie.plot),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posterPlaceholder() => Container(
        color: Colors.grey.shade300,
        child: const Center(child: Icon(Icons.local_movies, size: 48)),
      );

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 80,
              child: Text('$label:',
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 8),
          Expanded(child: Text(value.isNotEmpty ? value : 'N/A')),
        ],
      ),
    );
  }
}
