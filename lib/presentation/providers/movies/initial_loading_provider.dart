// vamos a crear un estado booleano para saber si 4 provider tiene datos para quitar el inicial loading

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'movies_providers.dart';

final initialLoadingProvider = Provider<bool>((ref) {
  //.isEmpty cuando esta vacio de datos es true, cuando esta lleno de datos es false
  final step1 = ref.watch(nowPlayingMoviesProvider).isEmpty;

  final step2 = ref.watch(popularMoviesProvider).isEmpty;

  final step3 = ref.watch(upcomingMoviesProvider).isEmpty;

  final step4 = ref.watch(topratedMoviesProvider).isEmpty;
  // si esta vacio es true aun no carga datos, con que uno sea true se muestra el inittial loading

  if (step1 || step2 || step3 || step4) return true;



  return false; // terminamos de cargar
});
