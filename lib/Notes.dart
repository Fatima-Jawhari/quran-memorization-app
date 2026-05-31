import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          'Hafez',
          style: GoogleFonts.cinzel(
            fontSize: 18,

            fontWeight: FontWeight.bold,
            color: Color(0xFF00CFFF),
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),

         // IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)),
        ],
      ),
      body: Scaffold(),
    );
  }
}
