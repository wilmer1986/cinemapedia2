import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class MovieHorizontalListview extends StatelessWidget {
  // argumentos que voy a necesitar, el list de las peliculas
  final List<Movie> movies; // obligatorio
  final String? title; // opcional
  final String? subTitle; // opcional
  final VoidCallback? loadNextPage; // opcional

  const MovieHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subTitle,
    this.loadNextPage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350, // altura
      child: Column(
        children: [
          // pregunto si el titulo o subtitulo es diferente de null para renderizar o mostar el titulo o subtitulo
          if (title != null || subTitle != null)
            _Title(title: title, subTitle: subTitle),

          Expanded(
            child: ListView.builder(
              itemCount: movies.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return _Slide(movie: movies[index]);
              },
            ),
          ),
        ],
      ),
    ); // definir un tamaño evitar que se desborde
  }
}

// vamos a crear un funcion slide para el listview builder
class _Slide extends StatelessWidget {
  
  final Movie movie;

  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Placeholder();
  }
}

// clase privada no necesita super
class _Title extends StatelessWidget {
  final String? title;
  final String? subTitle;

  // atributo privado no necesito el super
  const _Title({this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {
    // el estilo de la tamaño de la letra
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return Container(
      padding: const EdgeInsets.only(top: 10), // espacio de separacion vertical
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
      ), // espacion separacion a los lados
      // dentro del container para poner un children o  row o colum se usa un child
      child: Row(
        children: [
          const Spacer(),
          if (title != null)
            Text(title!, style: titleStyle), // puede ser nulo debo evaluar

          const Spacer(),
          const Spacer(),
          const Spacer(),
          const Spacer(),

          if (subTitle != null)
            FilledButton.tonal(
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              onPressed: () {},
              child: Text(subTitle!),
            ), // puede ser nulo debo evaluar

          const Spacer(),
        ],
      ),
    );
  }
}
