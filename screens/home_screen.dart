import 'package:flutter/material.dart';
import '../main.dart';
import '../data/dummy_movies.dart';
import '../models/movie.dart';
import 'search_screen.dart';
import 'favorites_screen.dart';
import 'movie_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const HomeScreen({super.key, required this.themeProvider});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedType = 'movie';
  String selectedGenre = 'All';

  List<Movie> get filteredMovies {
    List<Movie> list =
    dummyMovies.where((m) => m.type == selectedType).toList();
    if (selectedGenre != 'All') {
      list = list.where((m) => m.genre == selectedGenre).toList();
    }
    return list;
  }

  List<String> get genres {
    List<String> allGenres =
    filteredMovies.map((m) => m.genre).toSet().toList();
    allGenres.sort();
    return ['All', ...allGenres];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Browser"),
        actions: [
          IconButton(
            icon: Icon(widget.themeProvider.isDarkMode
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              setState(() {
                widget.themeProvider.toggleTheme();
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const SearchScreen()));
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
                child: Text('Categories', style: TextStyle(fontSize: 24))),
            ListTile(
              title: const Text('Movies'),
              onTap: () {
                setState(() {
                  selectedType = 'movie';
                  selectedGenre = 'All';
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: const Text('Series'),
              onTap: () {
                setState(() {
                  selectedType = 'series';
                  selectedGenre = 'All';
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: const Text('Shows'),
              onTap: () {
                setState(() {
                  selectedType = 'show';
                  selectedGenre = 'All';
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: const Text('Favorites'),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const FavoritesScreen()));
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: selectedGenre,
              items: genres
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedGenre = val!;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredMovies.length,
              itemBuilder: (ctx, i) {
                final movie = filteredMovies[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(movie.posterUrl, width: 50, fit: BoxFit.cover),
                    title: Text(movie.title),
                    subtitle:
                    Text("${movie.genre} • ${movie.year} • ⭐ ${movie.rating}"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MovieDetailsScreen(
                            movie: movie,
                            isFavorite: false,
                            onToggleFavorite: (m) {},
                          ),
                        ),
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
}
