import 'package:flutter/material.dart';
import 'package:lockin_app/services/supabase_service.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  List<Appointment> _appointments = [];

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final service = SupabaseService();
    final events = await service.fetchEvents();

    setState(() {
      _appointments = events.map((event) {
        return Appointment(
          startTime: event.start,
          endTime: event.end,
          subject: event.title,
          notes: event.description,
          color: Colors.blueAccent,
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendario de eventos'),
      ),
      body: SfCalendar(
        view: CalendarView.month,
        dataSource: EventDataSource(_appointments),
        monthViewSettings: const MonthViewSettings(
          appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
        ),
      ),
    );
  }
}

class EventDataSource extends CalendarDataSource {
  EventDataSource(List<Appointment> source) {
    appointments = source;
  }
}
