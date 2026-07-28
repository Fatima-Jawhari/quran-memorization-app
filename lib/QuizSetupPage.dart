import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/QuizPage.dart';
import 'package:quranapp/app_settings.dart';


class QuizSetupPage extends StatefulWidget {
  const QuizSetupPage({super.key});
  @override
  State<QuizSetupPage> createState() => _QuizSetupPageState();
}

class _QuizSetupPageState extends State<QuizSetupPage> {
  final settings = AppSettings();
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    settings.addListener(_rebuild); 
  }

  @override
  void dispose() {
    settings.removeListener(_rebuild); 
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _start() {
    final from = int.tryParse(_fromController.text.trim());
    final to = int.tryParse(_toController.text.trim());

    if (from == null || to == null) {
      setState(() => _error = settings.isArabic
          ? 'أدخل أرقام صفحات صحيحة'
          : 'Please enter valid page numbers.');
      return;
    }
    if (from < 1 || to > 604) {
      setState(() => _error = settings.isArabic
          ? 'الصفحات يجب أن تكون بين 1 و 604'
          : 'Pages must be between 1 and 604.');
      return;
    }
    if (from >= to) {
      setState(() => _error = settings.isArabic
          ? 'يجب أن تكون "من" أصغر من "إلى"'
          : '"From" must be less than "To".');
      return;
    }

    setState(() => _error = null);
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (context) => QuizPage(fromPage: from, toPage: to),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF00CFFF)),
        title: Text('quiz_title'.tr(),
            style: GoogleFonts.cinzel(
                color: Color(0xFF00CFFF), fontWeight: FontWeight.bold)),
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
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(10),
                      borderRadius: BorderRadius.circular(16),
                      border:
                          Border.all(color: Color(0xFF00CFFF).withAlpha(60)),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.psychology_outlined,
                            color: Color(0xFF00CFFF), size: 44),
                        SizedBox(height: 12),
                        Text('test_memorization'.tr(),
                            style: GoogleFonts.cinzel(
                                color: Colors.white,
                                fontSize: settings.fontSize,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text(
                          'test_desc'.tr(),
                          style: TextStyle(
                              color: Colors.white54,
                              fontSize: settings.fontSize - 4),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 36),
                  Text('select_page_range'.tr(),
                      style: TextStyle(
                          color: Colors.white38,
                          fontSize: 14,
                          )),
                  SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('from_page'.tr(),
                                style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: settings.fontSize - 4)),
                            SizedBox(height: 8),
                            TextField(
                              controller: _fromController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: settings.fontSize + 2,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '1',
                                hintStyle: TextStyle(color: Colors.white24),
                                filled: true,
                                fillColor: Colors.white.withAlpha(12),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                      color:
                                          Color(0xFF00CFFF).withAlpha(80)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                      color: Color(0xFF00CFFF), width: 1.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.only(top: 20, left: 16, right: 16),
                        child: Text('→',
                            style: TextStyle(
                                color: Color(0xFF00CFFF),
                                fontSize: 22,
                                fontWeight: FontWeight.bold)),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('to_page'.tr(),
                                style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: settings.fontSize - 4)),
                            SizedBox(height: 8),
                            TextField(
                              controller: _toController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: settings.fontSize + 2,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '604',
                                hintStyle: TextStyle(color: Colors.white24),
                                filled: true,
                                fillColor: Colors.white.withAlpha(12),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                      color:
                                          Color(0xFF00CFFF).withAlpha(80)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                      color: Color(0xFF00CFFF), width: 1.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  if (_error != null)
                    Text(_error!,
                        style:
                            TextStyle(color: Colors.redAccent, fontSize: 12),
                        textAlign: TextAlign.center),
                  SizedBox(height: 8),
                  Text('pages_range'.tr(),
                      style:
                          TextStyle(color: Colors.white24, fontSize: 11),
                      textAlign: TextAlign.center),
                  SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _start,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 56),
                      backgroundColor: Color(0xFF00CFFF),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text('start_quiz'.tr(),
                        style: GoogleFonts.cinzel(
                            color: Colors.white,
                            fontSize: settings.fontSize,
                            fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}