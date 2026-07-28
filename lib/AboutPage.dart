import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/app_settings.dart';


class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final settings = AppSettings();

  @override
  void initState() {
    super.initState();
    settings.addListener(_rebuild); 
  }

  @override
  void dispose() {
    settings.removeListener(_rebuild); 
    super.dispose();
  }

  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        forceMaterialTransparency: true, 
        iconTheme: IconThemeData(color: Color(0xFF00CFFF)),
        title: Text(
          'about'.tr(),
          style: GoogleFonts.cinzel(
            color: Color(0xFF00CFFF),
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: 2,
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
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.75), BlendMode.darken),
              ),
            ),
          ),
          ListView(
            padding: EdgeInsets.fromLTRB(20, 100, 20, 30),
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF00CFFF).withAlpha(30),
                        border: Border.all(
                            color: Color(0xFF00CFFF).withAlpha(100),
                            width: 1.5),
                      ),
                      child: Icon(Icons.menu_book,
                          color: Color(0xFF00CFFF), size: 38),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'hafez'.tr(),
                      style: GoogleFonts.cinzel(
                        color: Color(0xFF00CFFF),
                        fontSize: settings.fontSize + 4,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(
                          color: Colors.white38,
                          fontSize: settings.fontSize - 4),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28),
              _card(
                icon: Icons.info_outline,
                title: settings.isArabic ? 'ما هو حافظ؟' : 'What is Hafez?',
                body: settings.isArabic
                    ? 'حافظ هو تطبيق مرافق للقرآن الكريم مصمم لمساعدة المسلمين على القراءة والفهم والتأمل في القرآن. يوفر النص الكامل للقرآن مع الترجمات والتفسير في واجهة جميلة وسهلة الاستخدام.'
                    : 'Hafez is a Quran companion app designed to help Muslims read, understand, and reflect on the Holy Quran. It provides the full Quran text with translations, tafsir, and recitation features in a beautiful, easy-to-use interface.',
              ),
              SizedBox(height: 14),
              _card(
                icon: Icons.auto_stories_outlined,
                title: settings.isArabic ? 'المميزات' : 'Features',
                body: settings.isArabic
                    ? '• النص الكامل للقرآن بالعربية\n• الترجمة الإنجليزية\n• تفسير الطبري\n• تصفح السور والآيات\n• ملفات شخصية للمستخدمين\n• واجهة داكنة جميلة'
                    : '• Full Quran text in Arabic\n• English translations\n• Tafsir Al-Tabari\n• Surah browsing and verse navigation\n• User profiles and personalization\n• Clean dark UI optimized for reading',
              ),
              SizedBox(height: 14),
              _card(
                icon: Icons.favorite_outline,
                title: settings.isArabic ? 'مهمتنا' : 'Our Mission',
                body: settings.isArabic
                    ? 'جعل القرآن في متناول كل مسلم أينما كان، مع أدوات تساعده على تجاوز القراءة إلى الفهم الحقيقي لكلام الله.'
                    : "To make the Quran accessible to every Muslim, wherever they are, with tools that help them go beyond reading to truly understanding Allah's words.",
              ),
              SizedBox(height: 14),
             
              Center(
                child: Text(
                  settings.isArabic
                      ? 'صُنع بـ ❤️ للأمة الإسلامية'
                      : 'Made with ❤️ for the Ummah',
                  style: TextStyle(
                      color: Colors.white38,
                      fontSize: settings.fontSize - 2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card(
      {required IconData icon,
      required String title,
      required String body}) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withAlpha(10),
        border: Border.all(color: Color(0xFF00CFFF).withAlpha(60)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Color(0xFF00CFFF), size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.cinzel(
                    color: Color(0xFF00CFFF),
                    fontSize: settings.fontSize - 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            body,
            style: TextStyle(
              color: Colors.white70,
              fontSize: settings.fontSize - 2,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}