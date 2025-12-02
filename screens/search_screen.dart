import 'package:flutter/material.dart';
import '../data/dummy_movies.dart';
import '../models/movie.dart';
import 'movie_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  List<Movie> get filtered {
    if (query.isEmpty) return dummyMovies;
    return dummyMovies
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  void _openMovieDetails(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailsScreen(
          movie: movie,
          onToggleFavorite: (_) {},
          isFavorite: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search by title',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                setState(() {
                  query = val;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (ctx, i) {
                final movie = filtered[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(movie.posterUrl, width: 50, fit: BoxFit.cover),
                    title: Text(movie.title),
                    subtitle: Text("${movie.genre} • ${movie.type} • ⭐ ${movie.rating}"),
                    onTap: () => _openMovieDetails(movie),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
