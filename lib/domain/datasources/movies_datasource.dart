import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesDatasource {
  // establece las reglas para crear clases de tipo Moviedatasource

  
 Future<List<Movie>> getNowPlaying({int page = 1});


 
}
