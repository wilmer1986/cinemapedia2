import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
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

  // se crea una funcion para simplificar los metodos getnowplayin y popular que usan el mismo codigo
  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(
      json,
    ); // usa models moviedb el archivo moviedb_response, usa el constructor moviedbresponse.fromjson
    // results es list tipo moviemoviedb, pregunto si tiene posterpath, si tiene continuo si no tiene envio valor de no poster

    final List<Movie> movies = movieDBResponse
        .results // pregunto si la pelicula tiene posterpath, si no tiene la descarto y continuo con el mapeo
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {'page': page},
    ); // dio se conecta por el metodo get a the moviedb

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      '/movie/popular',
      queryParameters: {'page': page},
    ); // dio se conecta por el metodo get a the moviedb

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get(
      '/movie/upcoming',
      queryParameters: {'page': page},
    ); // dio se conecta por el metodo get a the moviedb

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      '/movie/top_rated',
      queryParameters: {'page': page},
    ); // dio se conecta por el metodo get a the moviedb

    return _jsonToMovies(response.data);
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get(
      '/movie/$id',
    ); // dio se conecta por el metodo get a the moviedb
    if (response.statusCode != 200) {
      throw Exception('Movie with id : $id not found');
    }

    final movieDetails = MovieDetails.fromJson(response.data);

    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);

    return movie;
  }

  @override
  Future<List<Movie>> searchMovies(String query) async{

    if( query.isEmpty) return[];

   final response = await dio.get(
      '/search/movie',
      queryParameters: {'query': query},
    ); // dio se conecta por el metodo get a the moviedb

    return _jsonToMovies(response.data);
  }
}
