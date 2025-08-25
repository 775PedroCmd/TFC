import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class TelaSintomas extends StatefulWidget {
  const TelaSintomas({super.key});

  @override
  State<TelaSintomas> createState() => _TelaSintomasState();
}

class _TelaSintomasState extends State<TelaSintomas> {
  final List<String> _sintomas = [];
  final TextEditingController _controller = TextEditingController();

  void _adicionarSintoma() {
    final texto = _controller.text.trim();
    if (texto.isNotEmpty) {
      setState(() {
        _sintomas.add(texto);
        _controller.clear();
      });
    }
  }

  void _removerSintoma(int index) {
    setState(() {
      _sintomas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sintomas',
          style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: Colors.pinkAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Descreva o sintoma",
                labelStyle: GoogleFonts.poppins(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add, color: Colors.pinkAccent),
                  onPressed: _adicionarSintoma,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _sintomas.isEmpty
                  ? Center(
                      child: Text("Nenhum sintoma registrado",
                          style: GoogleFonts.poppins(color: Colors.grey)),
                    )
                  : ListView.builder(
                      itemCount: _sintomas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.pink[50],
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(_sintomas[index],
                                style: GoogleFonts.poppins()),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _removerSintoma(index),
                            ),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
