
import 'package:cinemapedia/infrastructure/datasources/actor.moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// este es la implementacion del provider 
final actorsRepostoryProvider = Provider((ref) {
  // provider de solo lectura
  // repositorio inmutable 
  return ActorRepositoryImpl( ActorMovieDbDatasource());
});
