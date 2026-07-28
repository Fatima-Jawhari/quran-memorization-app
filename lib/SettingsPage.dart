import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/app_settings.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final settings = AppSettings();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF00CFFF)),
        title: Text('settings'.tr(),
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
                colorFilter:
                    ColorFilter.mode(Colors.black.withOpacity(0.75), BlendMode.darken),
              ),
            ),
          ),
          ListenableBuilder(
            listenable: settings,
            builder: (context, _) {
              return ListView(
                padding: EdgeInsets.fromLTRB(20, 100, 20, 30),
                children: [
                  _sectionLabel('quran_display'.tr()),
                  SizedBox(height: 10),
                  _card(Column(
                    children: [
                      // Font Size
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                        child: Row(
                          children: [
                            Icon(Icons.text_fields, color: Colors.white70),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('quran_font_size'.tr(),
                                      style: TextStyle(color: Colors.white)),
                                  Text(
                                   'preview_text'.tr(),
                                    style: GoogleFonts.scheherazadeNew(
                                      fontSize: settings.fontSize,
                                      color: Color(0xFF00CFFF),
                                    ),
                                    textDirection: Directionality.of(context),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              settings.fontSize.toStringAsFixed(0),
                              style: TextStyle(
                                  color: Color(0xFF00CFFF),
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Slider(
                        activeColor: Color(0xFF00CFFF),
                        inactiveColor: Colors.white12,
                        value: settings.fontSize,
                        min: 16,
                        max: 36,
                        divisions: 5,
                        label: settings.fontSize.toStringAsFixed(0),
                        onChanged: (v) => settings.setFontSize(v),
                      ),
                      SizedBox(height: 8),
                    ],
                  )),

                  SizedBox(height: 20),
                 _sectionLabel('language'.tr()),
                  SizedBox(height: 10),
                  _card(Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.language, color: Colors.white70),
                        title: Text('app_language'.tr(),
                            style: TextStyle(color: Colors.white)),
                        subtitle: Text(
  settings.isArabic
      ? 'surah_ui_arabic'.tr()
      : 'surah_ui_english'.tr(),
                          style: TextStyle(color: Colors.white38, fontSize: 11),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Row(
                          children: [
                            _langButton('english'.tr(), Icons.language_outlined),
                            SizedBox(width: 12),
                          _langButton('arabic'.tr(), Icons.translate),
                          ],
                        ),
                      ),
                    ],
                  )),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _langButton(String lang, IconData icon) {
  final isArabicButton = lang == 'arabic'.tr();
  final selected =
      isArabicButton ? settings.isArabic : !settings.isArabic;
    return Expanded(
      child: GestureDetector(
   onTap: () async {
if (lang == 'arabic'.tr())  {
    await context.setLocale(const Locale('ar'));
    await settings.setLanguage('Arabic');
  } else {
    await context.setLocale(const Locale('en'));
    await settings.setLanguage('English');
  }
},
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: selected
                ? Color(0xFF00CFFF).withAlpha(40)
                : Colors.white.withAlpha(10),
            border: Border.all(
              color: selected ? Color(0xFF00CFFF) : Colors.white24,
              width: selected ? 1.5 : 0.5,
            ),
          ),
          child: Column(
            children: [
              Icon(icon,
                  color: selected ? Color(0xFF00CFFF) : Colors.white54),
              SizedBox(height: 4),
              Text(lang,
                  style: TextStyle(
                      color: selected ? Color(0xFF00CFFF) : Colors.white54,
                      fontSize: 13,
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) => Text(
        label.toUpperCase(),
        style: TextStyle(
            color: Colors.white38, fontSize: 11, letterSpacing: 1.5),
      );

  Widget _card(Widget child) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withAlpha(12),
          border: Border.all(color: Color(0xFF00CFFF).withAlpha(60)),
        ),
        child: child,
      );
}