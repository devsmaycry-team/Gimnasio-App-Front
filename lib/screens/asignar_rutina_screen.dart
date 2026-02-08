import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AsignarRutinaScreen extends StatefulWidget {
  const AsignarRutinaScreen({super.key});

  @override
  State<AsignarRutinaScreen> createState() => _AsignarRutinaScreenState();
}

class _AsignarRutinaScreenState extends State<AsignarRutinaScreen> {
  final _nombreController = TextEditingController();
  final _objetivoController = TextEditingController();
  final String _nivelSeleccionado = 'Principiante';
  
  final List<Map<String, dynamic>> ejerciciosSeleccionados = [];
  final ImagePicker _picker = ImagePicker();

  // Función para capturar multimedia (Imagen o Video)
  Future<void> _pickMedia(int index, bool isVideo) async {
    final XFile? media = isVideo 
        ? await _picker.pickVideo(source: ImageSource.gallery)
        : await _picker.pickImage(source: ImageSource.gallery);

    if (media != null) {
      setState(() {
        if (isVideo) {
          ejerciciosSeleccionados[index]['video_path'] = media.path;
        } else {
          ejerciciosSeleccionados[index]['image_path'] = media.path;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Rutina"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Información General"),
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: "Nombre de la Rutina"),
            ),
            const SizedBox(height: 25),
            
            _buildSectionTitle("Ejercicios y Multimedia"),
            ...ejerciciosSeleccionados.asMap().entries.map((entry) => _buildEjercicioForm(entry.key)),
            
            const SizedBox(height: 15),
            OutlinedButton.icon(
              onPressed: _agregarEjercicio,
              icon: const Icon(Icons.add_box),
              label: const Text("Añadir Ejercicio"),
            ),
            
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: _guardarRutina,
                child: const Text("GUARDAR RUTINA COMPLETA"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEjercicioForm(int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ejercicio ${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => setState(() => ejerciciosSeleccionados.removeAt(index)),
                )
              ],
            ),
            const Divider(),
            Row(
              children: [
                Expanded(child: _miniTextField("Series", index, "series")),
                const SizedBox(width: 8),
                Expanded(child: _miniTextField("Reps", index, "repeticiones")),
              ],
            ),
            const SizedBox(height: 15),
            
            // SECCIÓN MULTIMEDIA (Imagen_url y Video_url en DER)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _mediaButton(
                  icon: Icons.image, 
                  label: "Imagen", 
                  color: Colors.blue, 
                  hasFile: ejerciciosSeleccionados[index]['image_path'] != null,
                  onTap: () => _pickMedia(index, false)
                ),
                _mediaButton(
                  icon: Icons.videocam, 
                  label: "Video", 
                  color: Colors.red, 
                  hasFile: ejerciciosSeleccionados[index]['video_path'] != null,
                  onTap: () => _pickMedia(index, true)
                ),
              ],
            ),
            if (ejerciciosSeleccionados[index]['image_path'] != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(File(ejerciciosSeleccionados[index]['image_path']), height: 100, width: double.infinity, fit: BoxFit.cover),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _mediaButton({required IconData icon, required String label, required Color color, required bool hasFile, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: hasFile ? Colors.green : color),
          Text(label, style: TextStyle(fontSize: 12, color: hasFile ? Colors.green : Colors.black54)),
          if (hasFile) const Icon(Icons.check_circle, size: 12, color: Colors.green),
        ],
      ),
    );
  }

  Widget _miniTextField(String label, int index, String key) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      onChanged: (val) => ejerciciosSeleccionados[index][key] = val,
    );
  }

  void _agregarEjercicio() {
    setState(() {
      ejerciciosSeleccionados.add({
        "series": "",
        "repeticiones": "",
        "image_path": null,
        "video_path": null,
      });
    });
  }

  void _guardarRutina() {
    // Aquí enviarías los Paths de archivos a tu Storage (Firebase/S3) y las URLs al Backend
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Rutina y Multimedia guardados correctamente")),
    );
    Navigator.pop(context);
  }

  Text _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple));
  }
}