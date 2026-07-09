import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class MoviesSlideshow extends StatelessWidget {
  final List<Movie> movies;

  const MoviesSlideshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 210,
      width: double.infinity,

      child: Swiper(
        viewportFraction: 0.62,
        itemCount: movies.length,
        scale: 0.9,
        autoplay: true,
        pagination: SwiperPagination(
        margin: EdgeInsets.only(top: 0),
        builder: DotSwiperPaginationBuilder(
        
         activeColor: colors.primary,
         color: colors.secondary,

        )),
        itemBuilder: (context, index) => _Slide(movie: movies[index]),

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

  const _Slide({
    required this.movie,
  }); // cuando sea atributo privado no se requiere el key, que los hace publico

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 10)),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress != null) {
                return const DecoratedBox(
                  decoration: BoxDecoration(color: Colors.black12),
                );
              }

              return FadeIn(child: child);
            },
          ),
        ),
      ),
    );
  }
}
