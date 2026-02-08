import 'package:flutter/material.dart';

class DetalleEjercicioScreen extends StatelessWidget {
  final Map<String, dynamic> ejercicio;

  const DetalleEjercicioScreen({super.key, required this.ejercicio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Header Visual (Solo imagen)
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.deepPurple,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'ej_${ejercicio['id']}',
                child: ejercicio['imagen_url'] != null
                    ? Image.network(
                        ejercicio['imagen_url'],
                        fit: BoxFit.cover,
                      )
                    : Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.deepPurple, Colors.deepPurple.shade300],
                          ),
                        ),
                        child: const Icon(Icons.fitness_center, size: 80, color: Colors.white),
                      ),
              ),
            ),
          ),

          // Contenido del Ejercicio
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              transform: Matrix4.translationValues(0, -30, 0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- AQUÍ EL ARREGLO: Quitamos el 'const' del Text ---
                    Text(
                      ejercicio['nombre']?.toString().toUpperCase() ?? "SIN NOMBRE",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildTypeChip(Icons.adjust, ejercicio['grupo_muscular'] ?? "N/A"),
                        const SizedBox(width: 8),
                        _buildTypeChip(Icons.handyman_outlined, ejercicio['equipo'] ?? "N/A"),
                      ],
                    ),
                    
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(),
                    ),

                    const Text(
                      "Instrucciones de Ejecución",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Mantenga una postura sólida. Realice el movimiento de forma controlada enfatizando la fase excéntrica del ejercicio para optimizar el reclutamiento de fibras en el grupo ${ejercicio['grupo_muscular'] ?? 'muscular'}.",
                      style: TextStyle(color: Colors.grey.shade700, height: 1.5),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Tutorial en Video",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    _buildVideoPlaceholder(),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 0,
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "VOLVER A LA BIBLIOTECA",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- MÉTODOS DE SOPORTE SIN CONSTANTES CONFLICTIVAS ---

  Widget _buildTypeChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.deepPurple),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlaceholder() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
          image: ejercicio['imagen_url'] != null
              ? DecorationImage(
                  image: NetworkImage(ejercicio['imagen_url']),
                  fit: BoxFit.cover,
                  opacity: 0.4,
                )
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.play_circle_fill, color: Colors.white, size: 60),
            const SizedBox(height: 8),
            Text(
              ejercicio['video_url'] != null ? "REPRODUCIR TUTORIAL" : "VIDEO NO DISPONIBLE",
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}