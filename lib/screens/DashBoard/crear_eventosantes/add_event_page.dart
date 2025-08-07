import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  File? _imageFile;
  File? _audioFile;

  bool _loading = false;

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _imageFile = File(picked.path));
  }

  Future<void> _pickAudio() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result != null) setState(() => _audioFile = File(result.files.single.path!));
  }

  Future<String?> _uploadFile(File file, String folder) async {
    final uid = const Uuid().v4();
    final path = '$folder/$uid-${file.path.split('/').last}';
    final bytes = await file.readAsBytes();
    final supabase = Supabase.instance.client;

    final res = await supabase.storage.from('events').uploadBinary(
      path,
      bytes,
      fileOptions: const FileOptions(upsert: true),
    );

    if (res.isEmpty) return null;
    final url = supabase.storage.from('events').getPublicUrl(path);
    return url;
  }

  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate() || _startDate == null || _endDate == null) return;

    setState(() => _loading = true);
    final supabase = Supabase.instance.client;
    final userId = supabase.auth.currentUser?.id;

    String? imageUrl;
    String? audioUrl;

    if (_imageFile != null) imageUrl = await _uploadFile(_imageFile!, 'images');
    if (_audioFile != null) audioUrl = await _uploadFile(_audioFile!, 'audios');

    await supabase.from('events').insert({
      'user_id': userId,
      'title': _titleController.text.trim(),
      'description': _descController.text.trim(),
      'start_time': _startDate!.toIso8601String(),
      'end_time': _endDate!.toIso8601String(),
      'image_url': imageUrl,
      'audio_url': audioUrl,
    });

    if (mounted) Navigator.pop(context);
    setState(() => _loading = false);
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );
    if (pickedTime == null) return;

    final finalDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    setState(() {
      if (isStart) {
        _startDate = finalDateTime;
      } else {
        _endDate = finalDateTime;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Evento')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (value) => value!.isEmpty ? 'Requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Descripción'),
              validator: (value) => value!.isEmpty ? 'Requerido' : null,
            ),
            const SizedBox(height: 12),
            ListTile(
              title: Text(_startDate == null
                  ? 'Selecciona fecha/hora de inicio'
                  : 'Inicio: $_startDate'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pickDateTime(isStart: true),
            ),
            ListTile(
              title: Text(_endDate == null
                  ? 'Selecciona fecha/hora de fin'
                  : 'Fin: $_endDate'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pickDateTime(isStart: false),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: Text(_imageFile == null ? 'Seleccionar imagen' : 'Imagen lista'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _pickAudio,
              icon: const Icon(Icons.audiotrack),
              label: Text(_audioFile == null ? 'Seleccionar audio' : 'Audio listo'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loading ? null : _saveEvent,
              child: Text(_loading ? 'Guardando...' : 'Guardar evento'),
            )
          ]),
        ),
      ),
    );
  }
}
