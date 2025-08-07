import 'package:lockin_app/models/event_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient client = Supabase.instance.client;

  Future<List<Event>> fetchEvents() async {
    final user = client.auth.currentUser;
    if (user == null) return [];

    final response = await client
        .from('events')
        .select()
        .eq('user_id', user.id)
        .order('start_time', ascending: true);

    return (response as List)
        .map((e) => Event.fromMap(e as Map<String, dynamic>))
        .toList();
  }
}
