/*
vamos a crear un provider que maneje un mapa donde vamos a tener las peliculas
{
 1: movie
 2: movie
 3: movie
 4: movie
 5: movie
}
aqui verificamos si la pelicula ya esta creada en nuestra base de datos, si no esta la agrega
*/

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/local_storage_repository.dart';
import 'package:cinemapedia/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoriteMoviesProvider = StateNotifierProvider((ref) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);

  return StorageMoviesNotifier(localStorageRepository: localStorageRepository);
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;

  final LocalStorageRepository localStorageRepository;

  StorageMoviesNotifier({required this.localStorageRepository}) : super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadFavoriteMovies(
      limit: 10,
      offset: page * 10,
    );

    page++;

    //para pasar al state que es un map debo hacer una conversion de list a map, sehace con un for

    final tempMovies = <int, Movie>{};

    for (final movie in movies) {
      //state = {...state, movie.id: movie};
      tempMovies[movie.id] = movie;
    }
     state = { ...state, ...tempMovies};

    return movies;
  }

  // este es el metodo para guarda pulsando el corazon

  Future<void> toggleFavoriteMovie(Movie movie) async {
    // llama al repositorio local para verificar si ya existe la pelicula con el movie.id.
    // la palabra await hace detener la ejecucion hasta que la base da datos responda
    // guarda el resultado true o false en la variable
    final isFavorite = await localStorageRepository.isFavoriteMovie(movie.id);
    //print('isfavorite : $isFavorite');
    // impactar la base de datos con el await
    //envia la pelicula al repositorio local para que la guarde
    // o la elimine si ya existia
    // el await garantiza que la base de datos se actualice antes de mostrar en pantalla
    await localStorageRepository.toggleFavoriteMovie(movie);
    // el await hace que se espera la ejecucion hasta que sea borrada de la base de datos

    // si es true es por que ya esta guardado, hay que borrar
    if (isFavorite) {
      state.remove(
        movie.id,
      ); // elemina de la base de datos pero no hay cambio en memoria
      state = {
        ...state,
      }; // actualizo el estado en memoria y hace render en el witget
      return; // este lo que hace para la ejecucion  y salirse del if
    }
    // si la pelicula no esta dentro del state lo agregamos
    state = {...state, movie.id: movie};
  }
}
