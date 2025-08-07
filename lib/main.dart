import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockin_app/app.dart';
import 'package:lockin_app/simple_bloc_observer.dart';
import 'package:lockin_app/themes/theme_provider.dart';
import 'package:provider/provider.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:user_repository/user_repository.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://nsyhvvrrkplmwvwwllgk.supabase.co', // Reemplaza con la tuya
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5zeWh2dnJya3BsbXd2d3dsbGdrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQzOTk0MzEsImV4cCI6MjA2OTk3NTQzMX0.YdC8eWATZ47c3HbpTD_ufBgXjv3TQaL9O4Ic55Vwa-M',  );

  final userRepo = SupabaseUserRepo(); // Cambiamos repo

  Bloc.observer = SimpleBlocObserver();

  CalendarDataSource dataSource;

  final currentUser = Supabase.instance.client.auth.currentUser;
  if (currentUser != null) {
    dataSource = await userRepo.getUserCalendarDataSource();
  } else {
    dataSource = MeetingDataSource([]);
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<UserRepo>.value(value: userRepo),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MyApp(userRepo, dataSource),
    ),
  );
}


