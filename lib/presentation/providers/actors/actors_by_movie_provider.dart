/*
lo que se busca hacer es un mapa, donde se va a tener el id de la pelicula 
1368337 este id va a apuntar a un instancia de  movie 
 {
  '1368337':<Actor>[],
  '1368338':<Actor>[],
  '1368339':<Actor>[],
  '1368340':<Actor>[],
 }
 voy a almacenar los id consultados, si ya existe en mi arreglo lo uso y  si no realizo otra petecion


*/

import 'package:cinemapedia/domain/entities/actor.dart';

import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';

import 'package:flutter_riverpod/legacy.dart';

final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) {
  final actorsRepository = ref.watch(actorsRepostoryProvider);

  return ActorsByMovieNotifier(getActors: actorsRepository.getActorsByMovie);
});

typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actor>>> {
  
  final GetActorsCallback getActors;

  ActorsByMovieNotifier({required this.getActors}) : super({});

  // cache en memoria
  // busco si tengo el id, si lo tengo el id es diferente de null no hago nada por que ya la tengo
  // pero si no la tengo salto a la siguiente lines para realizar la consulta
  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;

    print('realizando peticcion http');

    final List<Actor> actors = await getActors(movieId);
    // ...state clona el estado anterior, añado el nuevo id del movieid
    state = {...state, movieId: actors};
  }
}
