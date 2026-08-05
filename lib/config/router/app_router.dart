import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final approuter = GoRouter(
  routes: [
    GoRoute(
      path: '/', // por defecto es la pagina principal
      name: HomeScreen.name,
      builder: (context, state) => HomeScreen(),
      routes: [
      GoRoute(
      path: 'movie/:id', // por defecto es la pagina principal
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
