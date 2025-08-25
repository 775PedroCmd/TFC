import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicosPage extends StatefulWidget {
  const MedicosPage({super.key});

  @override
  State<MedicosPage> createState() => _MedicosPageState();
}

class _MedicosPageState extends State<MedicosPage> {
  List<String> medicos = ['Dra. Ana Paula', 'Dr. João Silva'];
  final TextEditingController _controller = TextEditingController();

  void adicionarMedico(String nome) {
    if (nome.trim().isEmpty) return;
    setState(() {
      medicos.add(nome.trim());
    });
    _controller.clear();
  }

  void editarMedico(int index, String novoNome) {
    if (novoNome.trim().isEmpty) return;
    setState(() {
      medicos[index] = novoNome.trim();
    });
  }

  void excluirMedico(int index) {
    setState(() {
      medicos.removeAt(index);
    });
  }

  void mostrarDialogoEditar(int index) {
    _controller.text = medicos[index];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Editar Médico"),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Nome do médico'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              editarMedico(index, _controller.text);
              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          ),
        ],
      ),
    );
  }

  void mostrarDialogoAdicionar() {
    _controller.clear();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Novo Médico"),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Nome do médico'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              adicionarMedico(_controller.text);
              Navigator.pop(context);
            },
            child: const Text("Adicionar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          'Gerenciar Médicos',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: medicos.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.local_hospital, color: Colors.pink),
                    title: Text(medicos[index], style: GoogleFonts.poppins()),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => mostrarDialogoEditar(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => excluirMedico(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Adicionar Médico"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                textStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: mostrarDialogoAdicionar,
            ),
          ),
        ],
      ),
    );
  }
}
