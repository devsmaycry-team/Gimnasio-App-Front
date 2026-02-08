import 'package:flutter/material.dart';

class EjercicioDetalleScreen extends StatefulWidget {
  final String nombre;
  final String musculo;

  const EjercicioDetalleScreen({
    super.key, 
    required this.nombre, 
    required this.musculo
  });

  @override
  State<EjercicioDetalleScreen> createState() => _EjercicioDetalleScreenState();
}

class _EjercicioDetalleScreenState extends State<EjercicioDetalleScreen> {
  List<bool> seriesCompletadas = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nombre),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECCIÓN MULTIMEDIA DESPLEGABLE ---
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ExpansionTile(
                leading: const Icon(Icons.play_circle_fill, color: Colors.deepPurple),
                title: const Text("Guía Visual (Imagen / Video)"),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // Botón para ver Imagen
                        ListTile(
                          leading: const Icon(Icons.image),
                          title: const Text("Ver Imagen de referencia"),
                          onTap: () => _showMediaDialog(context, "Imagen", Icons.image),
                        ),
                        const Divider(),
                        // Botón para ver Video
                        ListTile(
                          leading: const Icon(Icons.videocam),
                          title: const Text("Ver Video demostrativo"),
                          onTap: () => _showMediaDialog(context, "Video", Icons.videocam),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(widget.musculo, style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
            const Text("Instrucciones:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "Mantén los codos a 45 grados, baja controlado y sube explosivo.",
              style: TextStyle(color: Colors.grey),
            ),
            
            const Divider(height: 40),

            const Text("Progreso de hoy:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: seriesCompletadas.length,
              itemBuilder: (context, index) {
                return Card(
                  child: CheckboxListTile(
                    title: Text("Serie ${index + 1}"),
                    subtitle: const Text("10 reps - 60kg"),
                    value: seriesCompletadas[index],
                    onChanged: (bool? value) {
                      setState(() {
                        seriesCompletadas[index] = value!;
                      });
                    },
                  ),
                );
              },
            ),
            
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.save),
                label: const Text("GUARDAR REGISTRO"),
              ),
            )
          ],
        ),
      ),
    );
  }

  // --- FUNCIÓN PARA MOSTRAR LA IMAGEN O VIDEO EN UN POPUP ---
  void _showMediaDialog(BuildContext context, String tipo, IconData icono) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(icono, color: Colors.deepPurple),
            const SizedBox(width: 10),
            Text(tipo),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                'https://via.placeholder.com/400x300', // Aquí usarías widget.videoUrl o imagenUrl de tu DB
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text("Cargando $tipo del ejercicio..."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cerrar"),
          ),
        ],
      ),
    );
  }
}