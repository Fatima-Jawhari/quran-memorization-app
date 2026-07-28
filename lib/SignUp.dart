import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/BottomNavigation.dart';
import 'package:quranapp/Home.dart';
import 'package:quranapp/Signin.dart';
import 'package:quranapp/app_settings.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  // final settings = AppSettings();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController ConfirmpasswordController =
      TextEditingController();
  @override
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
                  'sign_up'.tr(),
                  style: GoogleFonts.cinzel(fontSize: 28, color: Colors.white),
                  textAlign: TextAlign.center,
                ),


















                SizedBox(height: 40),













                TextField(
  controller: nameController,
  style: TextStyle(color: Colors.white),
  decoration: InputDecoration(
    hintText: 'full_name'.tr(),
    hintStyle: TextStyle(color: Colors.white54),
    suffix: Icon(Icons.person, color: Color(0xFF00CFFF)),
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
                  controller: emailController,

                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'email'.tr(),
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
                    hintText: "password".tr(),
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
                    hintText: "confirm_password".tr(),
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
onPressed: () async {
  try {
    final response = await Supabase.instance.client.auth.signUp(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    final user = response.user;
    if (user != null) {
      
      await Supabase.instance.client.from('profiles').insert({
        'id': user.id,
        'name': nameController.text.trim(), 
        'email': emailController.text.trim(),
      });
    }

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BottomNavigationBarDetailState()),
    );
  } on AuthException catch (e) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
  }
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
    'sign_up'.tr(),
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
                      "already_have_account".tr(),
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
                        'sign_in'.tr(),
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