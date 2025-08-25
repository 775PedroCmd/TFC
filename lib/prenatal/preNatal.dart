import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PreNatalPage extends StatefulWidget {
  const PreNatalPage({super.key});

  @override
  State<PreNatalPage> createState() => _PreNatalPageState();
}

class _PreNatalPageState extends State<PreNatalPage> {
  List<Map<String, String>> fichas = [
    {
      'nome': 'Maria Souza',
      'data': '2025-05-10',
      'observacoes': 'Consulta inicial',
    },
    {
      'nome': 'Ana Clara',
      'data': '2025-05-15',
      'observacoes': '2ª consulta - tudo normal',
    },
  ];

  final TextEditingController nomeController = TextEditingController();
  final TextEditingController dataController = TextEditingController();
  final TextEditingController obsController = TextEditingController();

  void adicionarFicha() {
    if (nomeController.text.trim().isEmpty || dataController.text.trim().isEmpty) return;
    setState(() {
      fichas.add({
        'nome': nomeController.text.trim(),
        'data': dataController.text.trim(),
        'observacoes': obsController.text.trim(),
      });
    });
    limparCampos();
    Navigator.pop(context);
  }

  void editarFicha(int index) {
    if (nomeController.text.trim().isEmpty || dataController.text.trim().isEmpty) return;
    setState(() {
      fichas[index] = {
        'nome': nomeController.text.trim(),
        'data': dataController.text.trim(),
        'observacoes': obsController.text.trim(),
      };
    });
    limparCampos();
    Navigator.pop(context);
  }

  void excluirFicha(int index) {
    setState(() {
      fichas.removeAt(index);
    });
  }

  void mostrarDialogo({int? index}) {
    if (index != null) {
      nomeController.text = fichas[index]['nome']!;
      dataController.text = fichas[index]['data']!;
      obsController.text = fichas[index]['observacoes']!;
    } else {
      limparCampos();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? "Nova Ficha Pré-Natal" : "Editar Ficha"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: 'Nome da gestante'),
              ),
              TextField(
                controller: dataController,
                decoration: const InputDecoration(
                  labelText: 'Data da consulta',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () async {
                  final selectedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.tryParse(dataController.text) ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (selectedDate != null) {
                    dataController.text = selectedDate.toIso8601String().split('T')[0];
                  }
                },
              ),
              TextField(
                controller: obsController,
                decoration: const InputDecoration(labelText: 'Observações'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () => index == null ? adicionarFicha() : editarFicha(index),
            child: Text(index == null ? "Adicionar" : "Salvar"),
          ),
        ],
      ),
    );
  }

  void limparCampos() {
    nomeController.clear();
    dataController.clear();
    obsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          'Fichas de Pré-Natal',
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: fichas.length,
              itemBuilder: (context, index) {
                final ficha = fichas[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.pregnant_woman, color: Colors.pink),
                    title: Text(ficha['nome']!, style: GoogleFonts.poppins()),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Data: ${ficha['data']}'),
                        if (ficha['observacoes']!.isNotEmpty)
                          Text('Obs: ${ficha['observacoes']}', maxLines: 2, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => mostrarDialogo(index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => excluirFicha(index),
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
              label: const Text("Nova Ficha"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                textStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () => mostrarDialogo(),
            ),
          ),
        ],
      ),
    );
  }
}
