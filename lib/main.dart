import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/BottomNavigation.dart';
import 'package:quranapp/Home.dart';
import 'package:quranapp/Signin.dart';
import 'package:quranapp/app_settings.dart';

import 'package:quranapp/myapp.dart';
import 'package:quranapp/onBoarding.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tafsir_library/tafsir_library.dart';
void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await AppSettings().load();
  await TafsirLibrary.initialize();
  await Supabase.initialize(
    url: "https://quvwymggdethwaiejfap.supabase.co",
    anonKey: "sb_publishable_DktuSFw68Ach2-qDeNS-FA_U3Vu-HMO",
  );
runApp(
  EasyLocalization(
    supportedLocales: const [
      Locale('en'),
      Locale('ar'),
    ],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: ListenableBuilder(
      listenable: AppSettings(),
      builder: (context, _) {
        final fontSize = AppSettings().fontSize;

        return MaterialApp(
          debugShowCheckedModeBanner: false,

          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,

          theme: ThemeData(
            textTheme: TextTheme(
              bodyMedium: TextStyle(fontSize: fontSize),
              bodySmall: TextStyle(fontSize: fontSize - 2),
              bodyLarge: TextStyle(fontSize: fontSize + 2),
            ),
          ),

          home: const SplachScreen(),
        );
      },
    ),
  ),
);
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
      if (!mounted) return;
      final session = Supabase.instance.client.auth.currentSession;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => session == null
              ? OnBoardingPage()
              : BottomNavigationBarDetailState(),
        ),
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

//List pages = [HomePage(), TestPage(), RecitePage(), NotesPage()];

