import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/AboutPage.dart';
import 'package:quranapp/Profile.dart';
import 'package:quranapp/Signin.dart';
import 'package:quranapp/SurahDetails.dart';
import 'package:quranapp/main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  List surah=[];
  Future getSurah() async {
  final response= await get(Uri.parse("http://api.alquran.cloud/v1/quran/ar.alafasy"));

if (response.statusCode==200){
 final  data= jsonDecode(response.body);

setState(() {
  surah = data['data']['surahs'];
});
}
  }
  


  @override
  void initState() {
    super.initState();

    getSurah();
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
                "Fatima",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text("fatima@email.com"),
            ),

            ListTile(
              leading: Icon(Icons.person, color: Colors.white),
              title: Text("Profile", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
            ),

            Divider(color: Colors.white24),

            ListTile(
              leading: Icon(Icons.settings, color: Colors.white),
              title: Text("Settings", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsPage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.info_outline, color: Colors.white),
              title: Text("About Us", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutPage()),
                );
              },
            ),

            Divider(color: Colors.white24),

            ListTile(
              leading: Icon(Icons.logout, color: Colors.white),
              title: Text("Logout", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignIn()),
                );
              },
            ),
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
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),

          IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)), //
        ],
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Color(0xFF00CFFF).withAlpha(80),
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SurahPage(
          surahNumber: index + 1,
        ),
      ),
    );
  },

leading: Container(
  width: 42,
  height: 42,
  child: Center(
    child: Text(
      '${index + 1}',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 15,
      ),
    ),
  ),
),

        title: Text(
          surah[index]['englishName'],
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),

        subtitle: Text(
          surah[index]['englishNameTranslation'] ?? '',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),

       
        trailing: Text(
          surah[index]['name'],
          style: GoogleFonts.amiri(
            color: Color.fromARGB(255, 242, 243, 243),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  },
)
        ],
      ),
    );
  }

}