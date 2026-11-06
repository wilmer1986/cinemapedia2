import 'package:flutter/material.dart';

import 'package:cinemapedia/config/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cinemapedia/config/database/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // codigo para insertar en la base de datos
  // await db
  //     .into(db.favoriteMovies)
  //     .insert(
  //       FavoriteMoviesCompanion.insert(
  //         movieId: 1,
  //         backdropPath: 'backdropPath.png',
  //         originalTitle: 'mi primera pelicula',
  //         posterPath: 'posterPath.png',
  //         title: 'la primera pelicula',
  //       ),
  //     );

  // codigo para borrar en la base de datos
  // borrar todo
  // final deleteQuery = db.delete(db.favoriteMovies); //TODO FALTA EL WHERE
  // await deleteQuery.go();

  // final movies = await db.select(db.favoriteMovies).get();
  // print('movies : $movies');

  await dotenv.load(fileName: '.env');
  runApp(
    const ProviderScope(
      child: MainApp(),
    ), // modificacion para el provider, esta pendiente de todos los provider
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: approuter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}
