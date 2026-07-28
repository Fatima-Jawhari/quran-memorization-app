import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:quranapp/app_settings.dart';

class AiChatPage extends StatefulWidget {
  const AiChatPage({super.key});

  @override
  State<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> {
  final settings = AppSettings();
  TextEditingController controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<Map<String, String>> messages = [];
  bool _isTyping = false;

  static const String _geminiApiKey =
      "";

  @override
  void initState() {
    super.initState();
    settings.addListener(_rebuild);
  }

  @override
  void dispose() {
    settings.removeListener(_rebuild);
    controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<String> askAI(String message, {int attempt = 0}) async {
    try {
      final response = await http.post(
        Uri.parse(
          "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-lite:generateContent?key=$_geminiApiKey",
        ),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "systemInstruction": {
            "parts": [
              {
                "text":
                    "You are a respectful Qur'an assistant. STRICT LANGUAGE RULE: You must detect the language of the user's question. If the user asks in Arabic, you MUST output your entire response in Arabic. If the user asks in English, you MUST output your entire response in English. Never explain that you detected the language. Never mix languages."
              }
            ]
          },
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": message}
              ]
            }
          ],
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        final isOverloaded = response.statusCode == 503;
        if (isOverloaded && attempt < 2) {
          await Future.delayed(Duration(seconds: 2 * (attempt + 1)));
          return askAI(message, attempt: attempt + 1);
        }
        debugPrint(
            "Gemini error: ${data['error']?['message'] ?? response.body}");
        return isOverloaded
            ? "The AI is a bit busy right now — please try again in a moment."
            : "Sorry, something went wrong: ${data['error']?['message'] ?? 'unknown error'}";
      }

      return data["candidates"][0]["content"]["parts"][0]["text"];
    } catch (e) {
      debugPrint("Request failed: $e");
      return "Sorry, I couldn't reach the AI right now.";
    }
  }

  void sendMessage() async {
    if (controller.text.isEmpty) return;

    String userText = controller.text;

    setState(() {
      messages.add({"role": "user", "text": userText});
      _isTyping = true;
    });

    controller.clear();
    _scrollToBottom();

    String aiReply = await askAI(userText);

    setState(() {
      _isTyping = false;
      messages.add({"role": "ai", "text": aiReply});
    });

    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          "quran_ai".tr(),
          style: GoogleFonts.cinzel(
            color: Color(0xFF00CFFF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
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
              Colors.black.withAlpha(80),
              BlendMode.darken,
            ),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.all(10),
                itemCount: messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  // Typing indicator
                  if (_isTyping && index == messages.length) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        padding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(30),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _typingDot(0),
                            _typingDot(300),
                            _typingDot(600),
                          ],
                        ),
                      ),
                    );
                  }

                  final msg = messages[index];
                  bool isUser = msg["role"] == "user";

                  return Align(
                    alignment: isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      padding: EdgeInsets.all(12),
                      constraints: BoxConstraints(
                          maxWidth:
                              MediaQuery.of(context).size.width * 0.75),
                      decoration: BoxDecoration(
                        color: isUser
                            ? Color(0xFF00CFFF)
                            : Colors.white.withAlpha(30),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg["text"] ?? "",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: settings.fontSize),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      style: TextStyle(color: Colors.white),
                      onSubmitted: (_) => sendMessage(),
                      decoration: InputDecoration(
                        hintText: "ask_quran".tr(),
                        hintStyle: TextStyle(
                            color: Colors.white54,
                            fontSize: settings.fontSize),
                        filled: true,
                        fillColor: Colors.white.withAlpha(20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  IconButton(
                    icon: Icon(Icons.send, color: Color(0xFF00CFFF)),
                    onPressed: sendMessage,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _typingDot(int delayMs) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1.0),
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      builder: (context, value, _) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 3),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Color(0xFF00CFFF).withOpacity(value),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}