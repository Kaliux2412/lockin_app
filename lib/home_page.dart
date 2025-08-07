import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lockin_app/Account_screen.dart';
import 'package:lockin_app/Focus_screen.dart';
import 'package:lockin_app/Notes_screen.dart';
import 'package:lockin_app/componentes/menu.dart';
import 'package:lockin_app/screens/DashBoard/DashBoard_Principal.dart';

import 'package:syncfusion_flutter_calendar/calendar.dart';



// AREA QUE CONTROLA LA INTERFAZ DE BOTONES DE NAVEGACIÓN DE LA APRTE DE ABAJO, DE LA APP
class HomePage extends StatefulWidget {
  final CalendarDataSource dataSource; 

  const HomePage({Key? key, required this.dataSource}) : super(key: key); 
  @override
  State<HomePage> createState() => _HomePageState();

}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  void navigateBottonBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }
    @override
    Widget build(BuildContext context) {
      final List<Widget> _pages = [
          DashBoardPrincipal(dataSource: widget.dataSource),
              
          const NotesScreen(),

          const FocusScreen(),

          const AccountScreen(),
      ];
      return Scaffold(
        bottomNavigationBar: NavBarBotones(
          onTabChange: (index) => navigateBottonBar(index),
        ),
        body: _pages[_selectedIndex],
      );

  }

}
