import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'models/user.dart';

abstract class UserRepo {
  Stream<MyUser?> get user;
  Future<void> singIn(String email, String password);
  Future<MyUser> singUp(MyUser myUser, String password);
  Future<void> setUserData(MyUser user);
  Future<void> logOut();
  Future<CalendarDataSource> getUserCalendarDataSource();
}