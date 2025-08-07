import 'dart:developer';
import 'dart:ui';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:user_repository/src/entities/user_entity.dart';
import 'package:user_repository/src/models/meetingDataSource.dart';
import 'package:user_repository/src/models/user.dart';
import 'package:user_repository/src/user_repo.dart';

class SupabaseUserRepo implements UserRepo {
  final SupabaseClient _supabase = Supabase.instance.client;

  @override
  Stream<MyUser?> get user {
    return _supabase.auth.onAuthStateChange.map((data) async {
      final session = data.session;
      if (session == null) return MyUser.empty;

      final userId = session.user.id;
      final response = await _supabase
          .from('users')
          .select()
          .eq('userId', userId)
          .single();

      return MyUser.fromEntity(MyUserEntity.fromDocument(response));
    }).asyncMap((event) async => await event);
  }

  @override
  Future<MyUser> singUp(MyUser myUser, String password) async {
    final response = await _supabase.auth.signUp(
      email: myUser.email,
      password: password,
    );

    myUser.userId = response.user!.id;
    return myUser;
  }

  @override
  Future<void> singIn(String email, String password) async {
    try {
      await _supabase.auth.signInWithPassword(email: email, password: password);
    } catch (e) {
      log('Login Error: $e');
      rethrow;
    }
  }

  @override
  Future<void> setUserData(MyUser myUser) async {
    try {
      await _supabase.from('users').upsert(myUser.toEntity().toDocument());
    } catch (e) {
      log('Set Data Error: $e');
      rethrow;
    }
  }

  @override
  Future<void> logOut() async {
    await _supabase.auth.signOut();
  }

  @override
  Future<CalendarDataSource> getUserCalendarDataSource() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return MeetingDataSource([]);

    final response = await _supabase
        .from('events')
        .select()
        .eq('user_id', user.id);

    final appointments = response.map<Appointment>((data) {
      return Appointment(
        startTime: DateTime.parse(data['start']),
        endTime: DateTime.parse(data['end']),
        subject: data['title'] ?? 'Sin título',
        color: const Color(0xFF60A5FA),
      );
    }).toList();

    return MeetingDataSource(appointments);
  }
}
