import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAppbbar extends ConsumerWidget {
  const CustomAppbbar({super.key});

  // ubicacion en la parte superior de la pantalla titulo simbolo y busquedad
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      child: Padding(
        // para saber el espacio se puede envolver en un container y daler un color
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, color: colors.primary),
              const SizedBox(width: 5),
              Text('Cinemapedia', style: titleStyle),

              const Spacer(),

              IconButton(
                onPressed: () {
                  final movieRepository = ref.read(movieRepositoryProvider);
                  final searchQuery = ref.read(searchQueryProvier);

                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    delegate: SearchMovieDelegate(
                      searchMovies: (query) {
                        ref.read(searchQueryProvier.notifier).update((state) => query);
                        return  movieRepository.searchMovies(query);
                      },
                    ),
                  ).then((movie) {
                    if (movie == null) return;

                    context.push('/movie/${movie.id}');
                  });

                  // print(movie?.title);
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
