import 'package:flutter/material.dart';
import 'detalle_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peliculas = [
      {
        "titulo": "The Boys",
        "imagen": "assets/images/theboy.jpg",
        "descripcion":
            "Un grupo de vigilantes enfrenta a superhéroes corruptos."
      },
      {
        "titulo": "Reacher",
        "imagen": "assets/images/reacher.jpg",
        "descripcion":
            "Jack Reacher investiga una peligrosa conspiración."
      },
      {
        "titulo": "Invincible",
        "imagen": "assets/images/invincible.jpg",
        "descripcion":
            "Un joven descubre poderes extraordinarios heredados."
      },
      {
        "titulo": "Fallout",
        "imagen": "assets/images/fallout.jpg",
        "descripcion":
            "Una aventura postapocalíptica basada en el famoso videojuego."
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F171E),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F171E),
        centerTitle: true,
        title: const Text(
          "Prime Video",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        children: [

          // BANNER PRINCIPAL
          Stack(
            children: [

              Image.asset(
                "assets/images/banner.jpg",
                height: 280,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Container(
                height: 280,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black87,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 20,
                bottom: 25,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Prime Video Originals",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow),
                      label: const Text("Ver ahora"),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Series Recomendadas",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 270,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: peliculas.length,
              itemBuilder: (context, index) {

                final pelicula = peliculas[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetalleScreen(
                          titulo: pelicula["titulo"]!,
                          imagen: pelicula["imagen"]!,
                          descripcion: pelicula["descripcion"]!,
                        ),
                      ),
                    );
                  },

                  child: Container(
                    width: 170,
                    margin: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),

                      child: Column(
                        children: [

                          Expanded(
                            child: Image.asset(
                              pelicula["imagen"]!,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              pelicula["titulo"]!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Películas Populares",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 270,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: peliculas.length,
              itemBuilder: (context, index) {

                final pelicula = peliculas[index];

                return Container(
                  width: 170,
                  margin: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),

                    child: Column(
                      children: [

                        Expanded(
                          child: Image.asset(
                            pelicula["imagen"]!,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            pelicula["titulo"]!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F171E),
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Inicio",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Películas",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tv),
            label: "Series",
          ),
        ],
      ),
    );
  }
}