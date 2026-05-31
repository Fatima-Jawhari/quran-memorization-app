import 'package:flutter/material.dart';
import 'package:quranapp/Home.dart';
import 'package:quranapp/Notes.dart';
import 'package:quranapp/Recite.dart';
import 'package:quranapp/main.dart';

class BottomNavigationBarDetailState extends StatefulWidget {
  const BottomNavigationBarDetailState({super.key});

  @override
  State<BottomNavigationBarDetailState> createState() =>
      __BottomNavigationBarDetailStateState();
}

class __BottomNavigationBarDetailStateState
    extends State<BottomNavigationBarDetailState> {
  int SelectIndex = 0;
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[SelectIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: SelectIndex,
        onTap: (index) {
          SelectIndex = index;
          setState(() {});
        },
        selectedItemColor: Color(0xFF00CFFF),
        unselectedItemColor: Colors.grey,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
         // BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Test"),

          BottomNavigationBarItem(icon: Icon(Icons.mic), label: "Recite"),
          BottomNavigationBarItem(icon: Icon(Icons.note_add), label: "Notes"),
        ],
      ),
    );
  }
}

List pages = [HomePage(), TestPage(), RecitePage(), NotesPage()];
