import 'package:flutter/material.dart';

class CustomAppbbar extends StatelessWidget {
  const CustomAppbbar({super.key});

  // ubicacion en la parte superior de la pantalla titulo simbolo y busquedad
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      child: Padding(// para saber el espacio se puede envolver en un container y daler un color
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, color: colors.primary),
              const SizedBox(width: 5),
              Text('Cinemapedia',style: titleStyle,),
       
              const Spacer(),
      
              IconButton(onPressed: () {
                
              }, icon: const Icon(Icons.search))
            ],
          ),
        ),
      ),
    );
  }
}
