import 'package:flutter/material.dart';

class TelaCadastroGestante extends StatefulWidget {
  const TelaCadastroGestante({super.key});

  @override
  State<TelaCadastroGestante> createState() => _TelaCadastroGestanteState();
}

class _TelaCadastroGestanteState extends State<TelaCadastroGestante> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dataNascimentoController = TextEditingController();

  @override
  void dispose() {
    _dataNascimentoController.dispose();
    super.dispose();
  }

  Future<void> _selecionarData(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      locale: const Locale('pt', 'BR'),
    );
    if (picked != null) {
      _dataNascimentoController.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Gestante'),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: constraints.maxWidth > 600 ? 500 : double.infinity),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 8,
                color: Colors.pink[50],
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Preencha os dados abaixo',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink[400],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        _buildCampo('Identificação da gestante'),
                        _buildCampo('Nome completo'),
                        _buildCampoData('Data de nascimento', _dataNascimentoController),
                        _buildCampo('CPF', tipo: TextInputType.number),
                        _buildCampo('Contato', tipo: TextInputType.phone),
                        _buildCampo('Email', tipo: TextInputType.emailAddress),
                        _buildCampo('Senha', isSenha: true),
                        const SizedBox(height: 30),
                        _buildBotaoCadastrar(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCampo(String label,
      {bool isSenha = false, TextInputType tipo = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        keyboardType: tipo,
        obscureText: isSenha,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.pinkAccent),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.pinkAccent, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.pink[200]!),
          ),
        ),
        cursorColor: Colors.pinkAccent,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Campo obrigatório';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildCampoData(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.pinkAccent),
          suffixIcon: Icon(Icons.calendar_today, color: Colors.pinkAccent),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.pinkAccent, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.pink[200]!),
          ),
        ),
        onTap: () => _selecionarData(context),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Campo obrigatório';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildBotaoCadastrar() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Cadastro realizado com sucesso!')),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pinkAccent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'Cadastrar',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
