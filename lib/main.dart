import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranapp/myapp.dart';

void main() {
  runApp((Myapp()));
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
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignIn()),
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

//sign in page

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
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
              Colors.black.withOpacity(0.8),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  'Sign in ',
                  style: GoogleFonts.cinzel(fontSize: 28, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),

                TextField(
                  controller: emailController,

                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: TextStyle(color: Colors.white54),
                    suffix: Icon(Icons.email, color: Color(0xFF00CFFF)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF00CFFF)),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: TextStyle(color: Colors.white54),
                    suffix: Icon(Icons.lock, color: Color(0xFF00CFFF)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF00CFFF)),
                    ),
                  ),
                ),
                SizedBox(height: 8),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => _BottomNavigationBarDetailState(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 55),
                    backgroundColor: Color(0xFF00CFFF),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Sign In',
                    style: GoogleFonts.cinzel(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Colors.white54, fontSize: 13),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignUp()),
                        );
                      },
                      child: Text(
                        'Register',
                        style: GoogleFonts.cinzel(
                          fontSize: 13,
                          color: Color(0xFF00CFFF),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//sign up page,wma tnse tzide el google bs taarfe

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController ConfirmpasswordController =
      TextEditingController();
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    ConfirmpasswordController.dispose();
    super.dispose();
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
              Colors.black.withOpacity(0.8),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  'Sign Up ',
                  style: GoogleFonts.cinzel(fontSize: 28, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),

                TextField(
                  controller: emailController,

                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: TextStyle(color: Colors.white54),
                    suffix: Icon(Icons.email, color: Color(0xFF00CFFF)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF00CFFF)),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: TextStyle(color: Colors.white54),
                    suffix: Icon(Icons.lock, color: Color(0xFF00CFFF)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF00CFFF)),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Confirm Password',
                    hintStyle: TextStyle(color: Colors.white54),
                    suffix: Icon(Icons.lock, color: Color(0xFF00CFFF)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF00CFFF)),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 55),
                    backgroundColor: Color(0xFF00CFFF),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Sign Up',
                    style: GoogleFonts.cinzel(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an Account? ",
                      style: TextStyle(color: Colors.white54, fontSize: 13),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignIn()),
                        );
                      },
                      child: Text(
                        'Sign In',
                        style: GoogleFonts.cinzel(
                          fontSize: 13,
                          color: Color(0xFF00CFFF),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
            padding: EdgeInsets.all(12),
            itemCount: 114,

            itemBuilder: (context, index) {
              int surahNumber = index + 1;

              return Card(
                color: Colors.white.withAlpha(20),
                margin: EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SurahPage(surahNumber: surahNumber),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: Color(0xFF00CFFF),
                    child: Text(
                      '$surahNumber',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  title: Text(
                    quran.getSurahNameEnglish(surahNumber),
                    style: TextStyle(color: Colors.white),
                  ),

                  subtitle: Text(
                    quran.getSurahNameArabic(surahNumber),
                    style: TextStyle(color: Colors.white70),
                  ),

                  trailing: Text(
                    '${quran.getVerseCount(surahNumber)} ayahs',
                    style: TextStyle(color: Color(0xFF00CFFF)),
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

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container(decoration: BoxDecoration()));
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Center(child: Text("Settings Page")),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Us")),
      body: Center(child: Text("About Page")),
    );
  }
}

class _BottomNavigationBarDetailState extends StatefulWidget {
  const _BottomNavigationBarDetailState({super.key});

  @override
  State<_BottomNavigationBarDetailState> createState() =>
      __BottomNavigationBarDetailStateState();
}

class __BottomNavigationBarDetailStateState
    extends State<_BottomNavigationBarDetailState> {
  int SelectIndex = 0;
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[SelectIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: SelectIndex,
        onTap: (index) {
          SelectIndex = index;
          setState(() {});
        },
        selectedItemColor: Color(0xFF00CFFF),
        unselectedItemColor: Colors.grey,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Test"),

          BottomNavigationBarItem(icon: Icon(Icons.mic), label: "Recite"),
          BottomNavigationBarItem(icon: Icon(Icons.note_add), label: "Notes"),
        ],
      ),
    );
  }
}

class RecitePage extends StatefulWidget {
  const RecitePage({super.key});

  @override
  State<RecitePage> createState() => _RecitePageState();
}

class _RecitePageState extends State<RecitePage> {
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

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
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

List pages = [HomePage(), TestPage(), RecitePage(), NotesPage()];

class SurahPage extends StatelessWidget {
  final int surahNumber;
  const SurahPage({super.key, required this.surahNumber});

  @override
  Widget build(BuildContext context) {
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
                    SizedBox(height: 8),
                    Text(
                      '${quran.getVerseCount(surahNumber)} Verses',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    SizedBox(height: 12),
                    Divider(color: Colors.white24),
                    SizedBox(height: 12),

                    Text(
                      quran.basmala,
                      style: GoogleFonts.amiriQuran(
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
                              verseEndSymbol: true,
                            ),
                            style: GoogleFonts.amiriQuran(
                              fontSize: 24,
                              color: Colors.white,
                              height: 2.0,
                            ),
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                          ),

                          SizedBox(height: 12),
                          Divider(color: Colors.white24),
                          SizedBox(height: 8),

                          Text(
                            quran.getVerseTranslation(surahNumber, verseNumber),
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.left,
                            textDirection: TextDirection.ltr,
                          ),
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
