import 'package:flutter/material.dart';

class Vacina {
  String nome;
  String dataPrevista;
  String? dataTomada;
  bool tomada;

  Vacina({
    required this.nome,
    required this.dataPrevista,
    this.dataTomada,
    this.tomada = false,
  });
}

class TelaVacinasGestante extends StatefulWidget {
  const TelaVacinasGestante({super.key});

  @override
  State<TelaVacinasGestante> createState() => _TelaVacinasGestanteState();
}

class _TelaVacinasGestanteState extends State<TelaVacinasGestante> {
  final List<Vacina> _vacinas = [
    Vacina(nome: "DTPa (Tríplice Bacteriana)", dataPrevista: "20/05/2025"),
    Vacina(nome: "Influenza (Gripe)", dataPrevista: "15/06/2025"),
    Vacina(nome: "Hepatite B", dataPrevista: "01/07/2025"),
  ];

  void _marcarComoTomada(int index) {
    setState(() {
      _vacinas[index].tomada = true;
      _vacinas[index].dataTomada =
          DateTime.now().toString().substring(0, 10); // AAAA-MM-DD
    });
  }

  void _removerVacina(int index) {
    setState(() {
      _vacinas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Controle de Vacinas"),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: _vacinas.isEmpty
          ? const Center(
              child: Text(
                'Nenhuma vacina cadastrada.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _vacinas.length,
              itemBuilder: (context, index) {
                final vacina = _vacinas[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  color: vacina.tomada ? Colors.green[50] : Colors.pink[50],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      vacina.nome,
                      style: TextStyle(
                        color: vacina.tomada
                            ? Colors.green[900]
                            : Colors.pink[900],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      vacina.tomada
                          ? 'Tomada em: ${vacina.dataTomada}'
                          : 'Prevista para: ${vacina.dataPrevista}',
                      style: TextStyle(
                        color: vacina.tomada
                            ? Colors.green[700]
                            : Colors.pink[800],
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!vacina.tomada)
                          IconButton(
                            icon: const Icon(Icons.check_circle_outline),
                            color: Colors.green,
                            onPressed: () => _marcarComoTomada(index),
                          ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          color: Colors.red[300],
                          onPressed: () => _removerVacina(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}