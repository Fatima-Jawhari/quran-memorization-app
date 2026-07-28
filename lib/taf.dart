import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/app_settings.dart';

class TafsirSurahPage extends StatefulWidget {
  final int surahNumber;
  const TafsirSurahPage({super.key, required this.surahNumber});

  @override
  State<TafsirSurahPage> createState() => _TafsirSurahPageState();
}

class _TafsirSurahPageState extends State<TafsirSurahPage> {
   final settings = AppSettings();
  bool _isLoading = true;
  String? _error;
  Map<int, String> _tafsirTexts = {};

  @override
  void initState() {
    super.initState();
       settings.addListener(_onSettingsChanged); 
    _load();
  }
   void _onSettingsChanged() {
    setState(() {}); 
  }

  Future<void> _load() async {
    try {
      final verseCount = quran.getVerseCount(widget.surahNumber);
      final Map<int, String> texts = {};

      for (int v = 1; v <= verseCount; v++) {
        final url =
            'https://cdn.jsdelivr.net/gh/spa5k/tafsir_api@main/tafsir/ar-tafsir-al-tabari/${widget.surahNumber}/$v.json';
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          texts[v] = data['text'] ?? '';
        } else {
          texts[v] = '';
        }
      }

      if (mounted) {
        setState(() {
          _tafsirTexts = texts;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'Could not load tafsir: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final surahNumber = widget.surahNumber;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF00CFFF)),
        title: Text(
          quran.getSurahNameEnglish(surahNumber),
          style: GoogleFonts.cinzel(
            color: Color(0xFF00CFFF),
             fontSize: settings.fontSize, 
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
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
                  Color(0xFF09245A).withAlpha(255),
                  Colors.black,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              image: DecorationImage(
                image: AssetImage('assets/splach.jpg'),
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.75),
                  BlendMode.darken,
                ),
              ),
            ),
          ),
          SafeArea(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          color: Color(0xFF00CFFF),
                          strokeWidth: 2,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'جاري تحميل تفسير الطبري...'.tr(),
                          style: TextStyle(color: Colors.white54, fontSize: settings.fontSize, ),
                        ),
                      ],
                    ),
                  )
                : _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.error_outline,
                                  color: Color(0xFF00CFFF), size: 40),
                              SizedBox(height: 12),
                              Text(
                                _error!,
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 13),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.fromLTRB(16, 8, 16, 32),
                        itemCount: quran.getVerseCount(surahNumber) + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 20),
                              padding: EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF112095).withAlpha(120),
                                    Color(0xFF09245A).withAlpha(120),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: Color(0xFF00CFFF).withAlpha(80)),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    quran.getSurahNameArabic(surahNumber),
                                    style: GoogleFonts.amiri(
                                     fontSize: settings.fontSize, 
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    quran.getSurahNameEnglish(surahNumber),
                                    style: GoogleFonts.cinzel(
                                      fontSize: settings.fontSize, 
                                      color: Color(0xFF00CFFF),
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '${quran.getVerseCount(surahNumber)} Verses'.tr(),
                                    style: TextStyle(
                                        color: Colors.white38, fontSize: 11),
                                  ),
                                  SizedBox(height: 14),
                                  Divider(color: Colors.white12),
                                  SizedBox(height: 14),
                                  Text(
                                    quran.basmala,
                                    style: GoogleFonts.scheherazadeNew(
                                       fontSize: settings.fontSize, 
                                      color: Color(0xFF00CFFF),
                                      height: 2.0,
                                    ),
                                    textAlign: TextAlign.center,
                                    textDirection: Directionality.of(context),
                                  ),
                                ],
                              ),
                            );
                          }

                          final verseNumber = index;
                          final tafsirText = _tafsirTexts[verseNumber] ?? '';
                          final hasTafsir = tafsirText.isNotEmpty;

                          return Container(
                            margin: EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(10),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withAlpha(18),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Color(0xFF112095).withAlpha(80),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.menu_book_outlined,
                                              size: 13, color: Colors.white38),
                                          SizedBox(width: 5),
                                          Text(
                                            'تفسير الطبري',
                                            style: TextStyle(
                                              color: Colors.white38,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 3),
                                        decoration: BoxDecoration(
                                          color:
                                              Color(0xFF00CFFF).withAlpha(30),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Color(0xFF00CFFF),
                                            width: 0.5,
                                          ),
                                        ),
                                        child: Text(
                                          '﴾ $verseNumber ﴿',
                                          style: TextStyle(
                                            color: Color(0xFF00CFFF),
                                             fontSize: settings.fontSize, 
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.fromLTRB(14, 14, 14, 10),
                                  child: Text(
                                    quran.getVerse(surahNumber, verseNumber,
                                        verseEndSymbol: false),
                                    style: GoogleFonts.scheherazadeNew(
                                      fontSize: settings.fontSize, 
                                      color: Colors.white,
                                      height: 2.0,
                                    ),
                                    textAlign: TextAlign.right,
                                    textDirection:Directionality.of(context),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.fromLTRB(14, 0, 14, 14),
                                  padding: EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withAlpha(40),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border(
                                      left: BorderSide(
                                        color:
                                            Color(0xFF00CFFF).withAlpha(150),
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  child: hasTafsir
                                      ? Text(
                                          tafsirText,
                                          style: TextStyle(
                                            fontSize: settings.fontSize, 
                                            height: 1.8,
                                            color: Colors.white70,
                                          ),
                                          textAlign: TextAlign.right,
                                          textDirection:Directionality.of(context),
                                        )
                                      : Text(
                                          'لا يوجد تفسير لهذه الآية.',
                                          style: TextStyle(
                                            color: Colors.white30,
                                            fontSize: 12,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}