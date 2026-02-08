import 'package:app_gym/screens/DetalleEjercicioScreen.dart';
import 'package:flutter/material.dart';

class BibliotecaEjerciciosScreen extends StatefulWidget {
  const BibliotecaEjerciciosScreen({super.key});

  @override
  State<BibliotecaEjerciciosScreen> createState() => _BibliotecaEjerciciosScreenState();
}

class _BibliotecaEjerciciosScreenState extends State<BibliotecaEjerciciosScreen> {
  // Datos simulados (Reflejando la tabla Ejercicio del DER)
  List<Map<String, dynamic>> ejercicios = [
    {
      "id": 1,
      "nombre": "Press de Banca",
      "grupo_muscular": "Pecho",
      "equipo": "Barra",
      "imagen_url": "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=500",
      "video_url": "https://www.ejemplo.com/video.mp4",
    },
    {
      "id": 2,
      "nombre": "Sentadillas",
      "grupo_muscular": "Piernas",
      "equipo": "Barra",
      "imagen_url": "https://images.unsplash.com/photo-1574673003842-88001d93138b?q=80&w=500",
      "video_url": null,
    },
    {
      "id": 3,
      "nombre": "Vuelos Laterales",
      "grupo_muscular": "Hombros",
      "equipo": "Mancuernas",
      "imagen_url": null,
      "video_url": null,
    },
  ];

  String filtroMusculo = "Todos";

  @override
  Widget build(BuildContext context) {
    // Lógica de filtrado
    final ejerciciosFiltrados = filtroMusculo == "Todos"
        ? ejercicios
        : ejercicios.where((e) => e['grupo_muscular'] == filtroMusculo).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Biblioteca de Ejercicios"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildFilterBar(), // Barra de filtros superiores
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: ejerciciosFiltrados.length,
              itemBuilder: (context, index) {
                return _buildEjercicioCard(ejerciciosFiltrados[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEjercicioForm(),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // --- WIDGETS DE COMPONENTES ---

  Widget _buildFilterBar() {
    List<String> musculos = ["Todos", "Pecho", "Piernas", "Hombros", "Espalda", "Brazos"];
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: musculos.length,
        itemBuilder: (context, index) {
          bool isSelected = filtroMusculo == musculos[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: ChoiceChip(
              label: Text(musculos[index]),
              selected: isSelected,
              selectedColor: Colors.deepPurple,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
              onSelected: (val) {
                setState(() => filtroMusculo = musculos[index]);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildEjercicioCard(Map<String, dynamic> ej) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleEjercicioScreen(ejercicio: ej),
            ),
          );
        },
        leading: Hero(
          tag: 'ej_${ej['id']}',
          child: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Colors.deepPurple[50],
              borderRadius: BorderRadius.circular(10),
              image: ej['imagen_url'] != null 
                ? DecorationImage(image: NetworkImage(ej['imagen_url']), fit: BoxFit.cover)
                : null,
            ),
            child: ej['imagen_url'] == null 
                ? const Icon(Icons.fitness_center, color: Colors.deepPurple) 
                : null,
          ),
        ),
        title: Text(ej['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${ej['grupo_muscular']} | ${ej['equipo']}"),
        trailing: PopupMenuButton<String>(
          onSelected: (val) {
            if (val == 'edit') _showEjercicioForm(ejercicio: ej);
            if (val == 'delete') _confirmarEliminar(ej);
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit, size: 18), SizedBox(width: 8), Text("Editar")])),
            const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete, color: Colors.red, size: 18), SizedBox(width: 8), Text("Eliminar", style: TextStyle(color: Colors.red))])),
          ],
        ),
      ),
    );
  }

  // --- LÓGICA CRUD ---

  void _showEjercicioForm({Map<String, dynamic>? ejercicio}) {
    final nombreController = TextEditingController(text: ejercicio?['nombre'] ?? "");
    String grupo = ejercicio?['grupo_muscular'] ?? "Pecho";
    String equipo = ejercicio?['equipo'] ?? "Mancuernas";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => StatefulBuilder( // Para actualizar dropdowns dentro del modal
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 20, left: 20, right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ejercicio == null ? "Nuevo Ejercicio" : "Editar Ejercicio",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: "Nombre del Ejercicio", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: grupo,
                decoration: const InputDecoration(labelText: "Grupo Muscular"),
                items: ["Pecho", "Piernas", "Hombros", "Espalda", "Brazos"].map((m) => 
                  DropdownMenuItem(value: m, child: Text(m))).toList(),
                onChanged: (val) => setModalState(() => grupo = val!),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: equipo,
                decoration: const InputDecoration(labelText: "Equipamiento"),
                items: ["Mancuernas", "Barra", "Máquina", "Peso Corporal"].map((e) => 
                  DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (val) => setModalState(() => equipo = val!),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.image), label: const Text("Imagen"))),
                  const SizedBox(width: 10),
                  Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.video_library), label: const Text("Video"))),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
                  onPressed: () {
                    // Aquí iría la lógica para actualizar la lista o DB
                    Navigator.pop(context);
                  },
                  child: const Text("GUARDAR CAMBIOS"),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmarEliminar(Map<String, dynamic> ej) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmar"),
        content: Text("¿Estás seguro de eliminar '${ej['nombre']}'?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("CANCELAR")),
          TextButton(
            onPressed: () {
              setState(() => ejercicios.removeWhere((item) => item['id'] == ej['id']));
              Navigator.pop(context);
            },
            child: const Text("ELIMINAR", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}