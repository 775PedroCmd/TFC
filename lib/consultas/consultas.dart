import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../menu/menu.dart';

class ConsultasScreen extends StatefulWidget {
  @override
  _ConsultasScreenState createState() => _ConsultasScreenState();
}

class _ConsultasScreenState extends State<ConsultasScreen> {
  Map<int, bool> expandedItems = {};

  Color getStatusColor(String status) {
    switch (status) {
      case "Concluída":
        return Colors.green;
      case "Cancelada":
        return Colors.red;
      case "Reagendada":
        return Colors.blue;
      case "Marcada":
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Minhas Consultas",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      drawer: MenuDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Próximas Consultas",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('consultas').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Erro ao carregar consultas'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator(color: Colors.pinkAccent));
                  }

                  final consultas = snapshot.data!.docs;

                  if (consultas.isEmpty) {
                    return Center(child: Text('Nenhuma consulta encontrada.'));
                  }

                  return ListView.builder(
                    itemCount: consultas.length,
                    itemBuilder: (context, index) {
                      final consulta = consultas[index].data() as Map<String, dynamic>;
                      bool isExpanded = expandedItems[index] ?? false;

                      return Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                              title: Text(
                                consulta["tipo"] ?? "Consulta",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.pinkAccent,
                                ),
                              ),
                              subtitle: Row(
                                children: [
                                  Icon(Icons.info, color: getStatusColor(consulta["status"] ?? ""), size: 18),
                                  SizedBox(width: 6),
                                  Text(
                                    "Status: ${consulta["status"] ?? "Desconhecido"}",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: getStatusColor(consulta["status"] ?? ""),
                                    ),
                                  ),
                                ],
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.pinkAccent.withOpacity(0.2),
                                child: Icon(Icons.event, color: Colors.pinkAccent),
                              ),
                              trailing: Icon(
                                isExpanded ? Icons.expand_less : Icons.expand_more,
                                color: Colors.pinkAccent,
                              ),
                              onTap: () {
                                setState(() {
                                  expandedItems[index] = !isExpanded;
                                });
                              },
                            ),
                            if (isExpanded)
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Divider(color: Colors.pinkAccent, thickness: 1),
                                    SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(Icons.person, color: Colors.pinkAccent, size: 20),
                                        SizedBox(width: 8),
                                        Text(
                                          "Médico: ${consulta["medico"] ?? 'N/A'}",
                                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(Icons.local_hospital, color: Colors.pinkAccent, size: 20),
                                        SizedBox(width: 8),
                                        Text(
                                          "Hospital: ${consulta["hospital"] ?? 'N/A'}",
                                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(Icons.access_time, color: Colors.pinkAccent, size: 20),
                                        SizedBox(width: 8),
                                        Text(
                                          "Horário: ${consulta["hora"] ?? '---'} - Data: ${consulta["data"] ?? '--/--/----'}",
                                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}