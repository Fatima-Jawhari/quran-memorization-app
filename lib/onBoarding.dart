import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/Signin.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  PageController _pageController = PageController();
 
  List titles = [
    'Read Quran Peacefully \n Every Day',
    'Track Your \n Daily Progress',
    'Memorize With \n Ease',
  ];

  List subtitles = [
    'Enjoy a peaceful reading experience with clear \n Arabic text',
    'Set goals and track your Quran journey every day',
    'Smart tools to help you memorize and review Hifez',
  ];

  List images = [
    'assets/splach.jpg',
    'assets/splach.jpg',
    'assets/splach.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
           controller: _pageController,
          children: List.generate(3, (index) =>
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
                  image: AssetImage(images[index]),
                  fit: BoxFit.fill,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.6),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 30,
                    left: 20,
                    child: Text(
                      'Hifez',
                      style: GoogleFonts.cinzel(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 30,
                    right: 20,
                    child: GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Skip',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 129,
                    right: 20,
                    left: 20,
                    child: Text(
                      titles[index], 
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 90,
                    right: 20,
                    left: 20,
                    child: Text(
                      subtitles[index], 
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    right: 20,
                    left: 20,
                    child: ElevatedButton(
  onPressed: () {
    if (index == 2) {
     
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignIn()),
      );
    } else {
      
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(250, 50),
                        backgroundColor: Color(0xFF00CFFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        index == 2 ? 'Get Started' : 'Next',
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}