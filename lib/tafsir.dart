import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/app_settings.dart';

import 'package:quranapp/taf.dart';

//apk - aab
class TafsirHomePage extends StatefulWidget {
  const TafsirHomePage({super.key});

  @override
  State<TafsirHomePage> createState() => _TafsirHomePageState();
}

class _TafsirHomePageState extends State<TafsirHomePage> {
  final settings = AppSettings();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          'tafsir'.tr(),
          style: GoogleFonts.cinzel(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF00CFFF),
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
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
                  Colors.black.withAlpha(70),
                  BlendMode.darken,
                ),
              ),
            ),
          ),
          ListView.builder(
            padding: EdgeInsets.only(top: 8),
            itemCount: 114,
            itemBuilder: (context, index) {
              final surahNumber = index + 1;
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withAlpha(25),
                      Colors.white.withAlpha(10),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Color(0xFF00CFFF).withAlpha(80),
                    width: 1,
                  ),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TafsirSurahPage(surahNumber: surahNumber),
                      ),
                    );
                  },
                  leading: SizedBox(
                    width: 42,
                    height: 42,
                    child: Center(
                      child: Text(
                        '$surahNumber',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: settings.fontSize,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    quran.getSurahName(surahNumber),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: settings.fontSize,
                    ),
                  ),
                  subtitle: Text(
                    quran.getSurahNameEnglish(surahNumber),
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  trailing: Text(
                    quran.getSurahNameArabic(surahNumber),
                    style: GoogleFonts.amiri(
                      color: Color.fromARGB(255, 242, 243, 243),
                      fontSize: settings.fontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
