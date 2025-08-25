import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Map<DateTime, List<String>> _events;
  late DateTime _selectedDay;
  late DateTime _focusedDay;
  final TextEditingController _eventController = TextEditingController();

  final Color primaryPink = const Color(0xFFE91E63); // Rosa padrão

  @override
  void initState() {
    super.initState();
    _events = {};
    _selectedDay = DateTime.now();
    _focusedDay = DateTime.now();
    _carregarEventos();
  }

  // Carrega eventos do Firestore
  Future<void> _carregarEventos() async {
    final snapshot = await FirebaseFirestore.instance.collection('eventos').get();
    final Map<DateTime, List<String>> eventosCarregados = {};

    for (var doc in snapshot.docs) {
      final data = (doc['data'] as Timestamp).toDate();
      final evento = doc['evento'] as String;
      final dataKey = DateTime.utc(data.year, data.month, data.day);

      eventosCarregados.putIfAbsent(dataKey, () => []);
      eventosCarregados[dataKey]!.add(evento);
    }

    setState(() {
      _events = eventosCarregados;
    });
  }

  // Salva evento no Firestore e local
  void _addEvent(String event) async {
    final dateKey = DateTime.utc(_selectedDay.year, _selectedDay.month, _selectedDay.day);

    await FirebaseFirestore.instance.collection('eventos').add({
      'evento': event,
      'data': Timestamp.fromDate(dateKey),
    });

    setState(() {
      if (_events[dateKey] == null) {
        _events[dateKey] = [];
      }
      _events[dateKey]!.add(event);
      _eventController.clear();
    });
  }

  List<String> _getEventsForDay(DateTime day) {
    return _events[DateTime.utc(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryPink,
        title: const Text('Calendário de Consultas'),
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2000, 1, 1),
            lastDay: DateTime.utc(2100, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            eventLoader: _getEventsForDay,
            calendarStyle: CalendarStyle(
              selectedDecoration: BoxDecoration(
                color: primaryPink,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: primaryPink.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              markerDecoration: BoxDecoration(
                color: primaryPink,
                shape: BoxShape.circle,
              ),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(color: primaryPink, fontSize: 20, fontWeight: FontWeight.bold),
              leftChevronIcon: Icon(Icons.chevron_left, color: primaryPink),
              rightChevronIcon: Icon(Icons.chevron_right, color: primaryPink),
            ),
          ),
          const SizedBox(height: 8.0),
          ..._getEventsForDay(_selectedDay).map(
            (event) => ListTile(
              title: Text(event),
              leading: Icon(Icons.event, color: primaryPink),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryPink,
        onPressed: () => _mostrarDialogoAdicionarEvento(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _mostrarDialogoAdicionarEvento(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Novo Evento'),
        content: TextField(
          controller: _eventController,
          decoration: const InputDecoration(labelText: 'Nome do evento'),
          cursorColor: primaryPink,
        ),
        actions: [
          TextButton(
            child: Text('Cancelar', style: TextStyle(color: primaryPink)),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: Text('Salvar', style: TextStyle(color: primaryPink)),
            onPressed: () {
              final eventText = _eventController.text;
              if (eventText.isNotEmpty) {
                _addEvent(eventText);
              }
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
