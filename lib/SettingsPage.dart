import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  bool darkMode = true;
  bool notifications = true;
  double fontSize = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Settings",
          style: GoogleFonts.cinzel(
            color: Color(0xFF00CFFF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      extendBodyBehindAppBar: true,

      body: Stack(
        children: [

          // BACKGROUND
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF112095).withAlpha(200),
                  Color(0xFF09245A).withAlpha(230),
                  Colors.black,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),

              image: DecorationImage(
                image: AssetImage('assets/splach.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withAlpha(120),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // CONTENT
          ListView(
            padding: EdgeInsets.only(
              top: 120,
              left: 20,
              right: 20,
            ),

            children: [

              buildCard(
                child: SwitchListTile(
                  value: darkMode,
                  activeColor: Color(0xFF00CFFF),
                  title: Text(
                    "Dark Mode",
                    style: TextStyle(color: Colors.white),
                  ),
                  secondary: Icon(
                    Icons.dark_mode,
                    color: Colors.white,
                  ),
                  onChanged: (value) {
                    setState(() {
                      darkMode = value;
                    });
                  },
                ),
              ),

              SizedBox(height: 15),

              buildCard(
                child: SwitchListTile(
                  value: notifications,
                  activeColor: Color(0xFF00CFFF),
                  title: Text(
                    "Notifications",
                    style: TextStyle(color: Colors.white),
                  ),
                  secondary: Icon(
                    Icons.notifications,
                    color: Colors.white,
                  ),
                  onChanged: (value) {
                    setState(() {
                      notifications = value;
                    });
                  },
                ),
              ),

              SizedBox(height: 15),

              buildCard(
                child: Column(
                  children: [

                    ListTile(
                      leading: Icon(
                        Icons.text_fields,
                        color: Colors.white,
                      ),

                      title: Text(
                        "Quran Font Size",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    Slider(
                      activeColor: Color(0xFF00CFFF),
                      value: fontSize,
                      min: 16,
                      max: 40,
                      divisions: 6,
                      label: fontSize.toString(),
                      onChanged: (value) {
                        setState(() {
                          fontSize = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }

  Widget buildCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        gradient: LinearGradient(
          colors: [
            Colors.white.withAlpha(20),
            Colors.white.withAlpha(10),
          ],
        ),

        border: Border.all(
          color: Color(0xFF00CFFF).withAlpha(80),
        ),
      ),

      child: child,
    );
  }
}