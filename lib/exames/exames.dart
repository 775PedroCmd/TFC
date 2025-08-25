import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';

class Exame {
  String tipo;
  String data;
  String resultado;
  String observacoes;

  Exame({
    required this.tipo,
    required this.data,
    required this.resultado,
    required this.observacoes,
  });

  // Converter Firestore -> Exame
  factory Exame.fromMap(Map<String, dynamic> map) {
    return Exame(
      tipo: map['tipo'],
      data: map['data'],
      resultado: map['resultado'],
      observacoes: map['observacoes'],
    );
  }

  // Converter Exame -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'tipo': tipo,
      'data': data,
      'resultado': resultado,
      'observacoes': observacoes,
    };
  }
}

class TelaExamesGestante extends StatefulWidget {
  const TelaExamesGestante({super.key});

  @override
  State<TelaExamesGestante> createState() => _TelaExamesGestanteState();
}

class _TelaExamesGestanteState extends State<TelaExamesGestante> {
  final List<Exame> _listaExames = [];

  @override
  void initState() {
    super.initState();
    _carregarExames();
  }

  Future<void> _carregarExames() async {
    final snapshot = await FirebaseFirestore.instance.collection('exames').get();

    setState(() {
      _listaExames.clear();
      _listaExames.addAll(
        snapshot.docs.map((doc) => Exame.fromMap(doc.data())),
      );
    });
  }

  Widget _buildListaExames() {
    if (_listaExames.isEmpty) {
      return const Center(
        child: Text(
          'Nenhum exame disponível no momento.',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: _listaExames.length,
      itemBuilder: (context, index) {
        final exame = _listaExames[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: Colors.pink[50],
          child: ListTile(
            title: Text(
              exame.tipo,
              style: TextStyle(color: Colors.pink[900]),
            ),
            subtitle: Text(
              'Data: ${exame.data}\nResultado: ${exame.resultado}\nObservações: ${exame.observacoes}',
              style: TextStyle(color: Colors.pink[800]),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Exames'),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: _buildListaExames(),
    );
  }
}