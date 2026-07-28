import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/app_settings.dart';

class SurahPage extends StatefulWidget {
  final int surahNumber;
  const SurahPage({super.key, required this.surahNumber});

  @override
  State<SurahPage> createState() => _SurahPageState();
}

class _SurahPageState extends State<SurahPage> {
  final settings = AppSettings();

  @override
  void initState() {
    super.initState();
    settings.addListener(_onSettingsChanged);
  }

  @override
  void dispose() {
    settings.removeListener(_onSettingsChanged);
    super.dispose();
  }

  void _onSettingsChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final surahNumber = widget.surahNumber;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/splach.jpg'),
            fit: BoxFit.fill,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.7),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Color(0xFF00CFFF).withAlpha(60)),
                ),
                child: Column(
                  children: [
                    Text(
                      quran.getSurahNameArabic(surahNumber),
                      style: GoogleFonts.amiri(
                        fontSize: 28,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    if (!settings.isArabic)
                      Text(
                        quran.getSurahNameEnglish(surahNumber),
                        style: GoogleFonts.cinzel(
                          color: Color(0xFF00CFFF),
                          fontSize: 13,
                          letterSpacing: 1.5,
                        ),
                      ),
                    SizedBox(height: 8),
                    Text(
                      '${quran.getVerseCount(surahNumber)} ${settings.isArabic ? 'آية' : 'Verses'}',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    SizedBox(height: 12),
                    Divider(color: Colors.white24),
                    SizedBox(height: 12),
                    Text(
                      quran.basmala,
                      style: GoogleFonts.scheherazadeNew(
                        fontSize: 20,
                        color: Color(0xFF00CFFF),
                        height: 2.0,
                      ),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: quran.getVerseCount(surahNumber),
                  itemBuilder: (context, index) {
                    int verseNumber = index + 1;

                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(15),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white.withAlpha(20)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF00CFFF).withAlpha(40),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Color(0xFF00CFFF),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              '﴾ $verseNumber ﴿',
                              style: TextStyle(
                                color: Color(0xFF00CFFF),
                                fontSize: 12,
                              ),
                            ),
                          ),

                          SizedBox(height: 12),

                          Text(
                            quran.getVerse(
                              surahNumber,
                              verseNumber,
                              verseEndSymbol: false,
                            ),
                            style: GoogleFonts.scheherazadeNew(
                              fontSize: settings.fontSize, // ← dynamic
                              color: Colors.white,
                              height: 2.0,
                            ),
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                          ),

                          if (!settings.isArabic) ...[
                            SizedBox(height: 12),
                            Divider(color: Colors.white24),
                            SizedBox(height: 8),
                            Text(
                              quran.getVerseTranslation(surahNumber, verseNumber),
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 13,
                                fontStyle: FontStyle.normal,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.left,
                              textDirection: TextDirection.ltr,
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}