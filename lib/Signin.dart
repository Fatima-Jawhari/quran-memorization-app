import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/BottomNavigation.dart';
import 'package:quranapp/Home.dart';
import 'package:quranapp/SignUp.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart'; // for kIsWeb

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
void _showForgotPasswordDialog(BuildContext context) {
  final TextEditingController resetEmailController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Color(0xFF09245A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'reset_password'.tr(),
        style: GoogleFonts.cinzel(color: Colors.white, fontSize: 16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'reset_password_desc'.tr(),
            style: TextStyle(color: Colors.white54, fontSize: 13),
          ),
          SizedBox(height: 16),
          TextField(
            controller: resetEmailController,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'email'.tr(),
              hintStyle: TextStyle(color: Colors.white38),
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
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('cancel'.tr(), style: TextStyle(color: Colors.white54)),
        ),
        ElevatedButton(
          onPressed: () async {
            final email = resetEmailController.text.trim();
            if (email.isEmpty) return;

            Navigator.pop(context);

            try {
              await Supabase.instance.client.auth.resetPasswordForEmail(email);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Reset link sent! Check your email.'),
                    backgroundColor: Color(0xFF00CFFF).withOpacity(0.9),
                  ),
                );
              }
            } on AuthException catch (e) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.message)),
                );
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF00CFFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            'send_link'.tr(),
            style: GoogleFonts.cinzel(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}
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
          height: double.infinity,
          width: double.infinity,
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
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.8),
                BlendMode.darken,
              ),
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    'sign_in'.tr(),
                    style: GoogleFonts.cinzel(fontSize: 28, color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40),
        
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
                      hintText: 'password'.tr(),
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
                     onPressed: () => _showForgotPasswordDialog(context),
                      child: Text(
                        'forgot_password'.tr(),
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),
        
               
                  SizedBox(height: 16),
                  
        ElevatedButton(
          onPressed: () async {
            try {
        final response = await Supabase.instance.client.auth.signInWithPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        
        if (response.user != null && mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) =>BottomNavigationBarDetailState ()),
          );
        }
            } on AuthException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message)),
          );
        }
            } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Something went wrong: $e')),
          );
        }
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
                      'sign_in'.tr(),
                      style: GoogleFonts.cinzel(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
        
        
        
        SizedBox(height:18),
          Row(
                    children: const [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("or",style: TextStyle(color: Colors.white),),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),     
        
        
        
        SizedBox(height: 10,)
        ,
        OutlinedButton(
          onPressed: () async {
            await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: kIsWeb
            ? null
            : 'com.example.quranapp://login-callback',
            );
          },
        
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),
            side: BorderSide(color: Colors.grey.shade300),
            shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
        Image.asset(
          'assets/google.png', // Google logo
          width: 22,
          height: 22,
        ),
        const SizedBox(width: 12),
        Text(
          'continue_google'.tr(),
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
            ],
          ),
        ),
        
        
        
        
                  SizedBox(height: 16),
        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "no_account".tr(),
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
                          'register'.tr(),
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
