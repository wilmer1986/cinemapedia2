import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:cinemapedia/presentation/views/views.dart';
import 'package:go_router/go_router.dart';

final approuter = GoRouter(
  initialLocation: '/',
  routes: [

      ShellRoute(
        builder: (context, state, child) {
          return HomeScreen(childview: child);
        },
        routes: [
          GoRoute(
            path:'/' ,
            builder: (context, state) {
              return const HomeView();
            },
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

            GoRoute(
            path:'/favorites' ,
            builder: (context, state) {
              return const FavoritesView();
            },
            ),

        ]
        ), 







    // rutas padre / hijo
    // GoRoute(
    //   path: '/', // por defecto es la pagina principal
    //   name: HomeScreen.name,
    //   builder: (context, state) => HomeScreen(childview: HomeView(),),
    //   routes: [
    //   GoRoute(
    //   path: 'movie/:id', // por defecto es la pagina principal
    //   name: MovieScreen.name,
    //   builder: (context, state) {

    //     final movieId = state.pathParameters['id'] ?? 'no-id';

    //     return MovieScreen(movieId: movieId);
    //   },
    //   ),

   //   ]
    //),

    
  ],
);
