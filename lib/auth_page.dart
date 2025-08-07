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
//   final _nameController = TextEditingController();

//   final _formKey = GlobalKey<FormState>();
//   bool _isLogin = true;
//   bool _loading = false;

//   Future<void> _authenticate() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _loading = true);
//     final auth = Supabase.instance.client.auth;
//     final client = Supabase.instance.client;

//     try {
//       if (_isLogin) {
//         final response = await auth.signInWithPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );

//         if (response.session != null) {
//           if (mounted) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (_) => const HomePage()),
//             );
//           }
//         } else {
//           _showMessage('Inicio de sesión fallido. Verifica tus datos.');
//         }
//       } else {
//         final response = await auth.signUp(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );

//         final user = response.user;

//         if (user != null) {
//           // Guardar el nombre del usuario en la tabla personalizada
//           await client.from('users').insert({
//             'id': user.id,
//             'name': _nameController.text.trim(),
//           });

//           _showMessage('Registro exitoso. Revisa tu correo para confirmar tu cuenta.');
//         } else {
//           _showMessage('No se pudo registrar el usuario.');
//         }
//       }
//     } catch (e) {
//       _showMessage('Error: ${e.toString()}');
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   void _showMessage(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(32.0),
//           child: Card(
//             elevation: 10,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.lock, size: 48, color: Theme.of(context).colorScheme.primary),
//                     const SizedBox(height: 16),
//                     Text(
//                       _isLogin ? 'Iniciar sesión' : 'Crear cuenta',
//                       style: Theme.of(context).textTheme.headlineSmall,
//                     ),
//                     const SizedBox(height: 24),

//                     // Mostrar el campo nombre solo en registro
//                     if (!_isLogin)
//                       TextFormField(
//                         controller: _nameController,
//                         decoration: const InputDecoration(labelText: 'Nombre'),
//                         validator: (value) =>
//                             value == null || value.isEmpty ? 'Ingresa tu nombre' : null,
//                       ),

//                     if (!_isLogin) const SizedBox(height: 16),

//                     TextFormField(
//                       controller: _emailController,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(labelText: 'Correo electrónico'),
//                       validator: (value) =>
//                           value == null || value.isEmpty ? 'Ingresa tu correo' : null,
//                     ),
//                     const SizedBox(height: 16),
//                     TextFormField(
//                       controller: _passwordController,
//                       obscureText: true,
//                       decoration: const InputDecoration(labelText: 'Contraseña'),
//                       validator: (value) => value != null && value.length < 6
//                           ? 'Debe tener al menos 6 caracteres'
//                           : null,
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton.icon(
//                       onPressed: _loading ? null : _authenticate,
//                       icon: _loading
//                           ? const SizedBox(
//                               width: 20,
//                               height: 20,
//                               child: CircularProgressIndicator(strokeWidth: 2),
//                             )
//                           : Icon(_isLogin ? Icons.login : Icons.person_add),
//                       label: Text(_isLogin ? 'Iniciar sesión' : 'Registrarse'),
//                     ),
//                     const SizedBox(height: 12),
//                     TextButton(
//                       onPressed: () => setState(() => _isLogin = !_isLogin),
//                       child: Text(_isLogin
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

// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'home_page.dart';

// class AuthPage extends StatefulWidget {
//   const AuthPage({Key? key}) : super(key: key);

//   @override
//   State<AuthPage> createState() => _AuthPageState();
// }

// class _AuthPageState extends State<AuthPage> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _nameController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   bool _loading = false;
//   bool isLogin = true;

//   Future<void> _authenticate() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _loading = true);

//     try {
//       final auth = Supabase.instance.client.auth;

//       if (isLogin) {
//         await auth.signInWithPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//       } else {
//         final response = await auth.signUp(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//           data: {
//             'name': _nameController.text.trim(),
//           },
//         );
//         if (response.user == null) {
//           throw 'Error en el registro. Revisa tu correo para confirmar.';
//         }
//       }

//       final session = Supabase.instance.client.auth.currentSession;
//       if (session != null) {
//         if (!mounted) return;
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//         content: Text('Error: ${e.toString()}'),
//       ));
//     } finally {
//       setState(() => _loading = false);
//     }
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
//                     if (!isLogin)
//                       TextFormField(
//                         controller: _nameController,
//                         decoration: const InputDecoration(labelText: 'Nombre'),
//                         validator: (value) => value!.isEmpty ? 'Ingresa tu nombre' : null,
//                       ),
//                     TextFormField(
//                       controller: _emailController,
//                       decoration: const InputDecoration(labelText: 'Email'),
//                       validator: (value) =>
//                           value!.isEmpty ? 'Por favor ingresa tu email' : null,
//                     ),
//                     TextFormField(
//                       controller: _passwordController,
//                       obscureText: true,
//                       decoration: const InputDecoration(labelText: 'Contraseña'),
//                       validator: (value) =>
//                           value!.length < 6 ? 'Mínimo 6 caracteres' : null,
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
