import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/AboutPage.dart';
import 'package:quranapp/Profile.dart';
import 'package:quranapp/SettingsPage.dart';
import 'package:quranapp/Signin.dart';
import 'package:quranapp/SurahDetails.dart';
import 'package:quranapp/app_settings.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final settings = AppSettings();
  final supabase = Supabase.instance.client;
  Map<String, dynamic>? profile;
  List<Map<String, dynamic>> surah = [];

  @override
  void initState() {
    super.initState();
    settings.addListener(_rebuild);
    loadProfile();
    _loadSurahs(); // ← local, instant, no network
  }

  @override
  void dispose() {
    settings.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  // ← instant, no network call
  void _loadSurahs() {
    setState(() {
      surah = List.generate(114, (index) => {
        'number': index + 1,
        'name': quran.getSurahNameArabic(index + 1),
        'englishName': quran.getSurahName(index + 1),
        'englishNameTranslation': quran.getSurahNameEnglish(index + 1),
      });
    });
  }

  Future<void> loadProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;
    final data = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();
    if (mounted) setState(() => profile = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Colors.blue.withAlpha(70),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.transparent),
              accountName: Text(
                profile?['name'] ?? 'User',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: settings.fontSize),
              ),
              accountEmail: Text(
                profile?['email'] ?? '',
                style: TextStyle(fontSize: settings.fontSize - 2),
              ),
            ),
            _drawerTile(Icons.person, 'profile'.tr(),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()))),
            Divider(color: Colors.white24),
            _drawerTile(Icons.settings, 'settings'.tr(),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()))),
            _drawerTile(Icons.info_outline, 'about'.tr(),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutPage()))),
            Divider(color: Colors.white24),
            _drawerTile(Icons.logout, 'logout'.tr(), () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => SignIn()));
            }),
          ],
        ),
      ),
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
            itemCount: surah.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withAlpha(25),
                      Colors.white.withAlpha(10),
                    ],
                  ),
                  border: Border.all(
                      color: Color(0xFF00CFFF).withAlpha(80), width: 1),
                ),
                child: ListTile(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SurahPage(surahNumber: index + 1),
                    ),
                  ),
                  leading: SizedBox(
                    width: 42,
                    height: 42,
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: settings.fontSize - 2,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    settings.isArabic
                        ? surah[index]['name']
                        : surah[index]['englishName'],
                    style: settings.isArabic
                        ? GoogleFonts.amiri(
                            color: Colors.white,
                            fontSize: settings.fontSize,
                            fontWeight: FontWeight.bold,
                          )
                        : TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: settings.fontSize - 2,
                          ),
                  ),
                  subtitle: settings.isArabic
                      ? null
                      : Text(
                          surah[index]['englishNameTranslation'] ?? '',
                          style: TextStyle(
                              color: Colors.white54,
                              fontSize: settings.fontSize - 4),
                        ),
                  trailing: settings.isArabic
                      ? null
                      : Text(
                          surah[index]['name'],
                          style: GoogleFonts.amiri(
                            color: Color.fromARGB(255, 242, 243, 243),
                            fontSize: settings.fontSize + 2,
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

  Widget _drawerTile(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(label,
          style: TextStyle(
              color: Colors.white, fontSize: settings.fontSize - 2)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}