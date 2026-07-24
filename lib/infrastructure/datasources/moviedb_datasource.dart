import 'package:dio/dio.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

//el objetivo del datasource es leer la respuesta en el metodo getnowplaying y regresar un listado de movie
class MoviedbDatasource extends MoviesDatasource {
  // cliente de peticiones http para themoviedb, el datasource se conecta por dio a api de pelis 
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbkey,
        'language': 'es-MX',
      },
    ),
  ); // nivel de propiedad de la clase

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing',
     queryParameters: {
      'page':page
     }
    );// dio se conecta por el metodo get a the moviedb
    final movieDBResponse = MovieDbResponse.fromJson(response.data);// usa models moviedb el archivo moviedb_response, usa el constructor moviedbresponse.fromjson
    // results es list tipo moviemoviedb, pregunto si tiene posterpath, si tiene continuo si no tiene envio valor de no poster
    
    final List<Movie> movies = movieDBResponse.results// pregunto si la pelicula tiene posterpath, si no tiene la descarto y continuo con el mapeo
        .where((moviedb)=> moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }
}
