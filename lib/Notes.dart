import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/app_settings.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
   final settings = AppSettings();
  final supabase = Supabase.instance.client;
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> _notes = [];
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    setState(() => _loading = true);

    final userId = supabase.auth.currentUser?.id;
    if (userId == null) {
      setState(() => _loading = false);
      return;
    }

    try {
      final response = await supabase
          .from('notes')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      setState(() {
        _notes = List<Map<String, dynamic>>.from(response);
        _loading = false;
      });
    } catch (e) {
      debugPrint("Error loading notes: $e");
      setState(() => _loading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't load your notes. Check your connection.")),
        );
      }
    }
  }

  Future<void> _addNote() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _saving) return;

    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    setState(() => _saving = true);

    try {
      final response = await supabase
          .from('notes')
          .insert({'user_id': userId, 'text': text})
          .select()
          .single();

      setState(() {
        _notes.insert(0, response);
        _saving = false;
      });
      _controller.clear();
    } catch (e) {
      debugPrint("Error adding note: $e");
      setState(() => _saving = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't save note. Try again.")),
        );
      }
    }
  }

  Future<void> _deleteNote(String id) async {
  
    final removed = _notes.firstWhere((n) => n['id'] == id);
    final removedIndex = _notes.indexOf(removed);
    setState(() => _notes.removeWhere((n) => n['id'] == id));

    try {
      await supabase.from('notes').delete().eq('id', id);
    } catch (e) {
      debugPrint("Error deleting note: $e");
    
      setState(() => _notes.insert(removedIndex, removed));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't delete note. Try again.")),
        );
      }
    }
  }

  String _formatTime(String isoString) {
    final dt = DateTime.parse(isoString).toLocal();
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final mo = dt.month.toString().padLeft(2, '0');
    return "$h:$m - $d/$mo/${dt.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(
          "Notes".tr(),
          style: GoogleFonts.cinzel(
            color: const Color(0xFF00CFFF),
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
                  Colors.black.withAlpha(70),
                  BlendMode.darken,
                ),
              ),
            ),
        child: _loading
            ? const Center(child: CircularProgressIndicator(color: Color(0xFF00CFFF)))
            : RefreshIndicator(
                onRefresh: _loadNotes,
                color: const Color(0xFF00CFFF),
                child: Column(
                  children: [
                    Expanded(
                      child: _notes.isEmpty
                          ? const Center(
                              child: Text(
                                "No notes yet. Write your first one below.",
                                style: TextStyle(color: Colors.white70),
                                textAlign: TextAlign.center,
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(10),
                              itemCount: _notes.length,
                              itemBuilder: (context, index) {
                                final note = _notes[index];
                                return Dismissible(
                                  key: Key(note['id']),
                                  direction: DismissDirection.endToStart,
                                  onDismissed: (_) => _deleteNote(note['id']),
                                  background: Container(
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 20),
                                    margin: const EdgeInsets.symmetric(vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.red.withAlpha(180),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(Icons.delete, color: Colors.white),
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(vertical: 5),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withAlpha(30),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                note['text'] ?? "",
                                                style: const TextStyle(color: Colors.white),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                _formatTime(note['created_at']),
                                                style: const TextStyle(
                                                  color: Colors.white54,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline, color: Colors.white54),
                                          onPressed: () => _deleteNote(note['id']),
                                        ),
                                      ],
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
                              controller: _controller,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                hintText: "Write a note...".tr(),
                                hintStyle: const TextStyle(color: Colors.white54),
                                filled: true,
                                fillColor: Colors.white.withAlpha(20),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onSubmitted: (_) => _addNote(),
                            ),
                          ),
                          const SizedBox(width: 10),
                          _saving
                              ? const SizedBox(
                                  width: 32,
                                  height: 32,
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF00CFFF),
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : IconButton(
                                  icon: const Icon(Icons.add_circle, color: Color(0xFF00CFFF), size: 32),
                                  onPressed: _addNote,
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}