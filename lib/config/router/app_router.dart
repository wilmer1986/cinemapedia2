
import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final approuter = GoRouter(
  routes: [
    GoRoute(
      path: '/',// por defecto es la pagina principal 
      name: HomeScreen.name,
      builder: (context, state) => HomeScreen(),
      
      ),

  ]
  );
