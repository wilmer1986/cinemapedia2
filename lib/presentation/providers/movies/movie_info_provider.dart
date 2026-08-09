/*
lo que se busca hacer es un mapa, donde se va a tener el id de la pelicula 
1368337 este id va a apuntar a un instancia de  movie 
 {
  '1368337':Movie(),
  '1368338':Movie(),
  '1368339':Movie(),
  '1368340':Movie(),
 }
 voy a almacenar los id consultados, si ya existe en mi arreglo lo uso y  si no realizo otra petecion


*/

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieInfoProvider = StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) {
  final movieRepository = ref.watch(movieRepositoryProvider);

  return MovieMapNotifier(getMovie: movieRepository.getMovieById);
});

typedef GetMovieCallback = Future<Movie> Function(String movieId);

class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallback getMovie;

  MovieMapNotifier({required this.getMovie}) : super({});

  // cache en memoria
  // busco si tengo el id, si lo tengo el id es diferente de null no hago nada por que ya la tengo
  // pero si no la tengo salto a la siguiente lines para realizar la consulta
  Future<void> loadMovie(String movieId) async {
    if (state[movieId] != null) return;

    print('realizando peticcion http');

    final movie = await getMovie(movieId);
    // ...state clona el estado anterior, añado el nuevo id del movieid
    state = {...state, movieId: movie};
  }
}
