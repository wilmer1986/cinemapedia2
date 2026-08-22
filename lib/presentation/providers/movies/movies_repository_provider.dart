// el objetio es brindar la informacion de forma globlas de movie_repository_imple

// nova a cambiar, data que contiene no se va a modificar

// provider es un proveedor de informacion

import 'package:cinemapedia/infrastructure/datasources/moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// es la implementacion del provider
final movieRepositoryProvider = Provider((ref) {
  // provider de solo lectura
  // repositorio inmutable 
  return MovieRepositoryImpl( MoviedbDatasource());
});
