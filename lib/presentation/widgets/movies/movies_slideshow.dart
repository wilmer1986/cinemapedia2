import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class MoviesSlideshow extends StatelessWidget {
  final List<Movie> movies;

  const MoviesSlideshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      
      height: 210,
      width: double.infinity,

      child: Swiper(
        viewportFraction: 0.8,
        itemCount: movies.length,
        scale: 0.8,
        autoplay: true,
        itemBuilder: (context, index)=>_Slide(movie: movies[index]),
         // funcion flecha
         // _Slide(movie: movies[index])//paso la list movies a _slide

         // final movie = movies[index];
         // return _Slide(movie: movie);//paso la list movies a _slide
        
      ),
    );
  }
}

class _Slide extends StatelessWidget {

  final Movie movie;

  const _Slide({required this.movie});// cuando sea atributo privado no se requiere el key, que los hace publico

  @override
  Widget build(BuildContext context) {
    return const Placeholder(
     
    );
  }
}
