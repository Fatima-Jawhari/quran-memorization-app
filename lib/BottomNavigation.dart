import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:quranapp/Home.dart';
import 'package:quranapp/AiChat.dart';
import 'package:quranapp/Notes.dart';
import 'package:quranapp/QuizPage.dart';
import 'package:quranapp/QuizSetupPage.dart';
import 'package:quranapp/Recite.dart';

import 'package:quranapp/main.dart';
import 'package:quranapp/tafsir.dart';


class BottomNavigationBarDetailState extends StatefulWidget {
  const BottomNavigationBarDetailState({super.key});

  @override
  State<BottomNavigationBarDetailState> createState() =>
      __BottomNavigationBarDetailStateState();
}

class __BottomNavigationBarDetailStateState
    extends State<BottomNavigationBarDetailState> {
  int SelectIndex = 0;
  @override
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
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'.tr()),
    BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'tafsir'.tr()),
    BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Notes'.tr()),
    BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'discuss'.tr()),
    BottomNavigationBarItem(icon: Icon(Icons.question_answer), label: 'test'.tr()),
  ],
      ),
    );
  }
}

List pages = [HomePage(), TafsirHomePage(), NotesPage(), AiChatPage(),QuizSetupPage()];
