import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesRepository {
  // el repository es quien llama al datasource 
  Future<List<Movie>> getNowPlaying({int page = 1});
}
