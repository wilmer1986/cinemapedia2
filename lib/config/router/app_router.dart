import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:cinemapedia/presentation/views/views.dart';
import 'package:go_router/go_router.dart';

final approuter = GoRouter(
  initialLocation: '/',
  routes: [

    //rutas padre / hijo
    GoRoute(
      path: '/', // por defecto es la pagina principal
      name: HomeScreen.name,
      builder: (context, state) => HomeScreen(),
      routes: [
     GoRoute(
      path: 'movie/:id',
      name: MovieScreen.name,
      builder: (context, state) {

       final movieId = state.pathParameters['id'] ?? 'no-id';

        return MovieScreen(movieId: movieId);
      },
      ),
     ]
  ),
  ],
);
