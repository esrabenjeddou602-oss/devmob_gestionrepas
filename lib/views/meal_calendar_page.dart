import 'package:flutter/material.dart';

class MealCalendarPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calendrier des repas')),
      body: Center(child: Text('Ici on affichera le calendrier avec table_calendar')),
    );
  }
}
