import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  Stream<String> getLoadingMessages() {
    final messages = <String>[
      'Cargando peliculas',
      'aun no caga el aguila',
      'triple hp abelardo',
      'sonaron los tambores mi gente',
      'Caminante no hay camino, se hace el camino al caminar',
    ];

    return Stream.periodic(Duration(milliseconds: 1200), (step) {
      return messages[step];
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('espere por favor'),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 6),
          const SizedBox(height: 10),

          StreamBuilder(
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('cargando ...');

              return Text(snapshot.data!);
            },
          ),
        ],
      ),
    );
  }
}
