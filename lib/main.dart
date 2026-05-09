import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quranapp/Signin.dart';
import 'package:quranapp/myapp.dart';

void main() {
  runApp((Myapp()));
}

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SplachScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignIn()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF112095).withAlpha(200),
              Color(0xFF09245A).withAlpha(300),
              Colors.black.withAlpha(300),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          image: DecorationImage(
            image: AssetImage('assets/splach.jpg'),
            fit: BoxFit.fill,
            colorFilter: ColorFilter.mode(
              //hyda kermel y3atem el background mn wara wdal wadeh
              Colors.black.withOpacity(0.8),
              BlendMode.darken,
            ),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 200,
              bottom: 65,
              child: Image.asset('assets/logo.png', width: 110, height: 110),
            ),
            Positioned(
              right: 220,
              bottom: 70,
              child: Text(
                'Hafez',
                style: GoogleFonts.cinzel(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),

            Positioned(
              top: 60,
              right: 180,
              child: Text(
                '☽',
                style: TextStyle(fontSize: 28, color: Colors.white54),
              ),
            ),

            Positioned(
              top: 60,
              right: 180,
              child: Text(
                '☽',
                style: TextStyle(fontSize: 28, color: Colors.white54),
              ),
            ),
            Positioned(
              top: 60,
              right: 180,
              child: Text(
                '☽',
                style: TextStyle(fontSize: 28, color: Colors.white54),
              ),
            ),
            Positioned(
              top: 60,
              right: 180,
              child: Text(
                '☽',
                style: TextStyle(fontSize: 28, color: Colors.white54),
              ),
            ),

            Positioned(
              right: 180,
              bottom: 50,
              child: Text(
                'Your Quran Companion',
                style: GoogleFonts.cinzel(
                  fontSize: 10,
                  color: Colors.white60,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//sign in page



//sign up page,wma tnse tzide el google bs taarfe














class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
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

          IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)),
        ],
      ),
      body: Scaffold(),
    );
  }
}

//List pages = [HomePage(), TestPage(), RecitePage(), NotesPage()];//

