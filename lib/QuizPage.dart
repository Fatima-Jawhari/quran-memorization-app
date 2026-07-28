import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/app_settings.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class QuizPage extends StatefulWidget {
  final int fromPage;
  final int toPage;
  const QuizPage({super.key, required this.fromPage, required this.toPage});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final settings = AppSettings();
  final _supabase = Supabase.instance.client;

  late int _surah;
  late int _verse;
  late bool _askNext;
  bool _revealed = false;
  int _totalStars = 0;
  int _questionCount = 0;
  int _correct = 0;

  @override
  void initState() {
    super.initState();
    settings.addListener(_rebuild);
    _loadQuestion();
  }

  @override
  void dispose() {
    settings.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  List<Map<String, int>> _getAyahsInRange() {
    final List<Map<String, int>> ayahs = [];
    for (int s = 1; s <= 114; s++) {
      for (int v = 1; v <= quran.getVerseCount(s); v++) {
        final page = quran.getPageNumber(s, v);
        if (page >= widget.fromPage && page <= widget.toPage) {
          ayahs.add({'surah': s, 'verse': v});
        }
      }
    }
    return ayahs;
  }

  void _loadQuestion() {
    final ayahs = _getAyahsInRange();
    if (ayahs.isEmpty) return;

    final random = Random();
    Map<String, int> picked;
    bool askNext;
    int tries = 0;

    do {
      picked = ayahs[random.nextInt(ayahs.length)];
      askNext = random.nextBool();
      tries++;
      if (tries > 50) break;

      if (askNext) {
        final isLast =
            picked['verse'] == quran.getVerseCount(picked['surah']!);
        if (isLast && picked['surah'] == 114) continue;
      } else {
        if (picked['surah'] == 1 && picked['verse'] == 1) continue;
      }
      break;
    } while (true);

    setState(() {
      _surah = picked['surah']!;
      _verse = picked['verse']!;
      _askNext = askNext;
      _revealed = false;
    });
  }

  String _answerAyah() {
    if (_askNext) {
      final isLastOfSurah = _verse == quran.getVerseCount(_surah);
      if (isLastOfSurah) {
        return quran.getVerse(_surah + 1, 1, verseEndSymbol: false);
      }
      return quran.getVerse(_surah, _verse + 1, verseEndSymbol: false);
    } else {
      if (_verse == 1) {
        final prevCount = quran.getVerseCount(_surah - 1);
        return quran.getVerse(_surah - 1, prevCount, verseEndSymbol: false);
      }
      return quran.getVerse(_surah, _verse - 1, verseEndSymbol: false);
    }
  }

  Future<void> _submitAnswer(bool knew) async {
    setState(() {
      _questionCount++;
      if (knew) {
        _totalStars++;
        _correct++;
      }
    });

    if (knew) {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        try {
          final profile = await _supabase
              .from('profiles')
              .select('points')
              .eq('id', user.id)
              .maybeSingle();
          final current = (profile?['points'] ?? 0) as int;
          await _supabase.from('profiles').upsert({
            'id': user.id,
            'points': current + 1,
          });
        } catch (_) {}
      }
    }

    _loadQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF00CFFF)),
        title: Text(
          'quiz_title'.tr(),
          style: GoogleFonts.cinzel(
              color: Color(0xFF00CFFF), fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 18),
                SizedBox(width: 4),
                Text(
                  '$_totalStars',
                  style: TextStyle(
                      color: Colors.amber, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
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
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.75), BlendMode.darken),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10),

                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _chip(Icons.quiz_outlined,
                           '${'question'.tr()} ${_questionCount + 1}', null),
                        _chip(Icons.check_circle_outline,
                            '$_correct ${'correct'.tr()}', Colors.green),
                        _chip(Icons.star, '$_totalStars ⭐', Colors.amber),
                      ],
                    ),

                    SizedBox(height: 28),

                 
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(0xFF00CFFF).withAlpha(25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Color(0xFF00CFFF)),
                        ),
                        child: Text(
                          _askNext ? 'after_ayah'.tr() : 'before_ayah'.tr(),
                          style: TextStyle(
                            color: Color(0xFF00CFFF),
                            fontSize: settings.fontSize - 2,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                   
                    Center(
                      child: Text(
                        '${quran.getSurahNameArabic(_surah)}  •  آية $_verse',
                        style: GoogleFonts.amiri(
                            color: Colors.white54,
                            fontSize: settings.fontSize),
                      ),
                    ),
                    SizedBox(height: 12),

                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(12),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: Color(0xFF00CFFF).withAlpha(80)),
                      ),
                      child: Text(
                        quran.getVerse(_surah, _verse,
                            verseEndSymbol: false),
                        style: GoogleFonts.scheherazadeNew(
                          fontSize: settings.fontSize + 4,
                          color: Colors.white,
                          height: 2.0,
                        ),
                        textAlign: TextAlign.center,
                        textDirection: Directionality.of(context),
                      ),
                    ),

                    SizedBox(height: 24),

                 
                    if (!_revealed)
                      Center(
                        child: Text(
                          'think_reveal'.tr(),
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: settings.fontSize - 2,
                          ),
                        ),
                      ),

                    SizedBox(height: 16),

                
                    if (!_revealed)
                      OutlinedButton(
                        onPressed: () => setState(() => _revealed = true),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(double.infinity, 52),
                          side: BorderSide(color: Color(0xFF00CFFF)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          'reveal_answer'.tr(),
                          style: TextStyle(
                            color: Color(0xFF00CFFF),
                            fontWeight: FontWeight.bold,
                            fontSize: settings.fontSize,
                          ),
                        ),
                      ),

                  
                    if (_revealed) ...[
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Color(0xFF00CFFF).withAlpha(15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: Color(0xFF00CFFF).withAlpha(120)),
                        ),
                        child: Column(
                          children: [
                            Text(
                              _askNext ? 'next_ayah'.tr() : 'prev_ayah'.tr(),
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: settings.fontSize - 4,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              _answerAyah(),
                              style: GoogleFonts.scheherazadeNew(
                                fontSize: settings.fontSize + 2,
                                color: Colors.white,
                                height: 2.0,
                              ),
                              textAlign: TextAlign.center,
                              textDirection: Directionality.of(context),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        'did_you_know'.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: settings.fontSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 14),

                   
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _submitAnswer(false),
                              icon: Icon(Icons.close, color: Colors.white),
                              label: Text(
                                'no'.tr(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: settings.fontSize,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(0, 54),
                                backgroundColor: Colors.red.withAlpha(180),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14)),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _submitAnswer(true),
                              icon:
                                  Icon(Icons.star, color: Colors.amber),
                              label: Text(
                                'yes'.tr(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: settings.fontSize,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(0, 54),
                                backgroundColor:
                                    Colors.green.withAlpha(180),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],

                    SizedBox(height: 16),

                    
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'end_session'.tr(),
                        style: TextStyle(
                          color: Colors.white24,
                          fontSize: settings.fontSize - 2,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label, Color? color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFF00CFFF).withAlpha(50)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color ?? Color(0xFF00CFFF), size: 14),
          SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color ?? Colors.white70,
              fontSize: settings.fontSize - 6,
            ),
          ),
        ],
      ),
    );
  }
}