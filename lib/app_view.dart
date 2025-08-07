import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockin_app/blocs/bloc/authentication_bloc.dart';
import 'package:lockin_app/home_page.dart';
import 'package:lockin_app/screens/auth/blocs/sign_in_bloc/sign_in_bloc.dart';
import 'package:lockin_app/screens/auth/views/WelcomeScreen.dart';
import 'package:lockin_app/themes/app_themes.dart';
import 'package:lockin_app/themes/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class MyAppView extends StatelessWidget {
   final CalendarDataSource dataSource; // ✅ Agrega esto

  const MyAppView({Key? key, required this.dataSource}) : super(key: key); 
  

  @override
  Widget build(BuildContext context) {
        return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Uniflow',
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light, // Dinámico
          home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
            builder: (context, state) {
              if (state.status == AuthenticationStatus.authenticated) {
                return BlocProvider(
                  create: (context) => SignInBloc(
                    context.read<AuthenticationBloc>().userRepo,
                  ),
                  child: HomePage(dataSource: dataSource),
                );
              } else {
                return const WelcomeScreen();
              }
            },
          ),
        );
      },
    );
    
  }
}



// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:lockin_app/themes/theme_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:syncfusion_flutter_calendar/calendar.dart';
// import 'screens/DashBoard/crear_eventosantes/calendar_data_source.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final supabase = Supabase.instance.client;
//   late CalendarDataSource _dataSource = EventDataSource([]);

//   @override
//   void initState() {
//     super.initState();
//     cargarEventos();
//   }

//   Future<void> cargarEventos() async {
//     final user = supabase.auth.currentUser;
//     if (user == null) return;

//     final response = await supabase
//         .from('eventos')
//         .select()
//         .eq('user_id', user.id)
//         .order('start');

//     final eventos = response.map((e) => Appointment(
//       subject: e['title'],
//       startTime: DateTime.parse(e['start']),
//       endTime: DateTime.parse(e['end']),
//       notes: e['image_url'] ?? '',
//       location: e['audio_url'] ?? '',
//     )).toList();

//     setState(() {
//       _dataSource = EventDataSource(eventos);
//     });
//   }

//   Future<void> mostrarFormularioAgregarEvento() async {
//     String titulo = '';
//     DateTime inicio = DateTime.now();
//     DateTime fin = inicio.add(const Duration(hours: 1));
//     File? imagenSeleccionada;
//     File? audioSeleccionado;

//     showDialog(
//       context: context,
//       builder: (_) => StatefulBuilder(
//         builder: (context, setState) {
//           return AlertDialog(
//             title: const Text('Nuevo evento'),
//             content: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   TextField(
//                     decoration: const InputDecoration(labelText: 'Título del evento'),
//                     onChanged: (value) => titulo = value,
//                   ),
//                   const SizedBox(height: 10),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.calendar_today),
//                     label: const Text('Seleccionar fecha'),
//                     onPressed: () async {
//                       final date = await showDatePicker(
//                         context: context,
//                         initialDate: inicio,
//                         firstDate: DateTime(2020),
//                         lastDate: DateTime(2100),
//                       );
//                       if (date != null) {
//                         final time = await showTimePicker(
//                           context: context,
//                           initialTime: TimeOfDay.fromDateTime(inicio),
//                         );
//                         if (time != null) {
//                           setState(() {
//                             inicio = DateTime(date.year, date.month, date.day, time.hour, time.minute);
//                             fin = inicio.add(const Duration(hours: 1));
//                           });
//                         }
//                       }
//                     },
//                   ),
//                   const SizedBox(height: 10),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.image),
//                     label: const Text('Subir imagen'),
//                     onPressed: () async {
//                       final picker = ImagePicker();
//                       final picked = await picker.pickImage(source: ImageSource.gallery);
//                       if (picked != null) {
//                         setState(() {
//                           imagenSeleccionada = File(picked.path);
//                         });
//                       }
//                     },
//                   ),
//                   if (imagenSeleccionada != null)
//                     const Text('📷 Imagen seleccionada'),
//                   const SizedBox(height: 10),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.audiotrack),
//                     label: const Text('Subir audio'),
//                     onPressed: () async {
//                       final result = await FilePicker.platform.pickFiles(type: FileType.audio);
//                       if (result != null) {
//                         setState(() {
//                           audioSeleccionado = File(result.files.single.path!);
//                         });
//                       }
//                     },
//                   ),
//                   if (audioSeleccionado != null)
//                     const Text('🎵 Audio seleccionado'),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () async {
//                       final user = supabase.auth.currentUser;
//                       if (user == null || titulo.isEmpty) return;

//                       String? imageUrl;
//                       String? audioUrl;

//                       if (imagenSeleccionada != null) {
//                         final imageBytes = await imagenSeleccionada!.readAsBytes();
//                         final fileName = 'imagenes/${DateTime.now().millisecondsSinceEpoch}.jpg';
//                         await supabase.storage.from('eventos').uploadBinary(fileName, imageBytes);
//                         imageUrl = supabase.storage.from('eventos').getPublicUrl(fileName);
//                       }

//                       if (audioSeleccionado != null) {
//                         final audioBytes = await audioSeleccionado!.readAsBytes();
//                         final fileName = 'audios/${DateTime.now().millisecondsSinceEpoch}.mp3';
//                         await supabase.storage.from('eventos').uploadBinary(fileName, audioBytes);
//                         audioUrl = supabase.storage.from('eventos').getPublicUrl(fileName);
//                       }

//                       await supabase.from('eventos').insert({
//                         'user_id': user.id,
//                         'title': titulo,
//                         'start': inicio.toIso8601String(),
//                         'end': fin.toIso8601String(),
//                         'image_url': imageUrl,
//                         'audio_url': audioUrl,
//                       });

//                       Navigator.pop(context);
//                       cargarEventos();
//                     },
//                     child: const Text('Guardar evento'),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Provider.of<ThemeProvider>(context);
//     final user = supabase.auth.currentUser;

//     return Scaffold(
//       appBar: AppBar(
//         title: Row(
//           children: [
//             Image.asset(
//               theme.isDarkMode ? 'assets/logo_dark.png' : 'assets/logo_app.png',
//               scale: 12,
//             ),
//             const SizedBox(width: 8),
//             const Text("LockIn", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 30, fontFamily: 'Averia')),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(theme.isDarkMode ? Icons.visibility : Icons.visibility_off),
//             onPressed: () => theme.toggleTheme(),
//           ),
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () async {
//               await supabase.auth.signOut();
//               if (mounted) Navigator.pushReplacementNamed(context, '/login');
//             },
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Text('Bienvenido${user?.userMetadata?['nombre'] != null ? ', ${user!.userMetadata!['nombre']}' : ''}'),
//             const SizedBox(height: 10),
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   color: Theme.of(context).cardColor,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.shade300,
//                       blurRadius: 5,
//                       offset: const Offset(2, 2),
//                     )
//                   ],
//                 ),
//                 child: SfCalendar(
//                   view: CalendarView.week,
//                   dataSource: _dataSource,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: mostrarFormularioAgregarEvento,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
