// import 'package:flutter/material.dart';
// import 'package:lockin_app/app_view.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class AuthPage extends StatefulWidget {
//   const AuthPage({Key? key}) : super(key: key);

//   @override
//   State<AuthPage> createState() => _AuthPageState();
// }

// class _AuthPageState extends State<AuthPage> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool isLogin = true;
//   bool _obscurePassword = true;
//   final _formKey = GlobalKey<FormState>();
//   bool _loading = false;

//   // Expresión regular para validar email
//   final _emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

//   Future<void> _authenticate() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _loading = true);
//     final auth = Supabase.instance.client.auth;

//     try {
//       if (isLogin) {
//         final response = await auth.signInWithPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//         if (response.user != null) {
//           _goToHomePage();
//         }
//       } else {
//         final response = await auth.signUp(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//         if (response.user != null) {
//           _goToHomePage();
//         }
//       }
//     } on AuthException catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//         content: Text('Error: ${e.message}'),
//       ));
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//         content: Text('Error inesperado: ${e.toString()}'),
//       ));
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   void _goToHomePage() {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => const HomePage()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(32.0),
//           child: Card(
//             elevation: 8,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       isLogin ? 'Iniciar sesión' : 'Registrarse',
//                       style: Theme.of(context).textTheme.titleLarge,
//                     ),
//                     const SizedBox(height: 16),
//                     TextFormField(
//                       controller: _emailController,
//                       decoration: const InputDecoration(labelText: 'Email'),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Por favor ingresa tu email';
//                         } else if (!_emailRegex.hasMatch(value)) {
//                           return 'Email no válido';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 16),
//                     TextFormField(
//                       controller: _passwordController,
//                       obscureText: _obscurePassword,
//                       decoration: InputDecoration(
//                         labelText: 'Contraseña',
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                           ),
//                           onPressed: () => setState(() {
//                             _obscurePassword = !_obscurePassword;
//                           }),
//                         ),
//                       ),
//                       validator: (value) =>
//                           value != null && value.length < 6
//                               ? 'Mínimo 6 caracteres'
//                               : null,
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton(
//                       onPressed: _loading ? null : _authenticate,
//                       child: Text(_loading
//                           ? 'Cargando...'
//                           : isLogin
//                               ? 'Iniciar'
//                               : 'Registrar'),
//                     ),
//                     TextButton(
//                       onPressed: () => setState(() => isLogin = !isLogin),
//                       child: Text(isLogin
//                           ? '¿No tienes cuenta? Regístrate'
//                           : '¿Ya tienes cuenta? Inicia sesión'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

