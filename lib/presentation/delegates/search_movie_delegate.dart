import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final SearchMoviesCallback searchMovies;

  SearchMovieDelegate({required this.searchMovies});

  @override
  String get searchFieldLabel => 'Buscar pelicula';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      // vamos a colocar un condicional con isnotempty para qeu la x aparescas solo cuano hay texto

      // el query es propio de searchdelegate, al pulsar lo que hago es igualarlo a cadena vacia para borral
      //  if (query.isNotEmpty)
      FadeIn(
        animate: query.isNotEmpty,
        duration: Duration(milliseconds: 350),
        child: IconButton(
          onPressed: () => query = '',
          icon: Icon(Icons.clear_rounded),
        ),
      ),
    ];
  }

  @override // se usa para salir de busqueda
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: Icon(Icons.arrow_back_ios_new_rounded),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const Text('buildResults');
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder(
      future: searchMovies(query),

      builder: (context, snapshot) {
        final movies = snapshot.data ?? [];

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return ListTile(title: Text(movie.title),);
          },
        );
      },
    );
  }
}
