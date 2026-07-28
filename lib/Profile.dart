import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quranapp/app_settings.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
   final settings = AppSettings();
  final supabase = Supabase.instance.client;
  Map<String, dynamic>? profile;
  bool loading = true;
  bool _editingName = false;
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    setState(() => loading = true);
    final user = supabase.auth.currentUser;
    if (user == null) { setState(() => loading = false); return; }
    try {
      final data = await supabase.from('profiles').select().eq('id', user.id).maybeSingle();
      setState(() {
        profile = data;
        _nameController.text = data?['name'] ?? '';
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  Future<void> _saveName() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;
    try {
      await supabase.from('profiles').upsert({
        
        'id': user.id,
        'name': _nameController.text.trim(),
        'email': user.email,
        'points': int.tryParse(profile?['points'].toString() ?? '0') ?? 0,
      });
      setState(() {
        profile = {...?profile, 'name': _nameController.text.trim()};
        _editingName = false;
      });
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('name_updated'.tr()), backgroundColor: Color(0xFF00CFFF).withOpacity(0.9)),
      );
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;
    final initial = (profile?['name'] ?? user?.email ?? '?').toString().substring(0, 1).toUpperCase();

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
       title: Text(
  'profile_title'.tr(), style: GoogleFonts.cinzel(color: Color(0xFF00CFFF), fontWeight: FontWeight.bold)),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF112095).withAlpha(200), Color(0xFF09245A).withAlpha(255), Colors.black],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              image: DecorationImage(
                image: AssetImage('assets/splach.jpg'), fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.75), BlendMode.darken),
              ),
            ),
          ),
          loading
              ? Center(child: CircularProgressIndicator(color: Color(0xFF00CFFF)))
              : user == null
                  ? Center(child: Text('not_logged_in'.tr(), style: TextStyle(color: Colors.white70)))
                  : ListView(
                      padding: EdgeInsets.fromLTRB(20, 60, 20, 20),
                      children: [
                        // Avatar
                        Center(
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 50,
                                backgroundColor: Color(0xFF00CFFF).withAlpha(40),
                                child: Text(
                                  initial,
                                  style: GoogleFonts.cinzel(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF00CFFF)),
                                ),
                              ),
                              Positioned(
                                bottom: 0, right: 0,
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Color(0xFF00CFFF),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.edit, size: 14, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 8),
                        Center(
                          child: Text(
                           profile?['name'] ?? 'no_name'.tr(),
                            style: GoogleFonts.cinzel(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Center(
                          child: Text(
                            user.email ?? '',
                            style: TextStyle(color: Colors.white54, fontSize: 13),
                          ),
                        ),
                        SizedBox(height: 28),

                   
                      _buildSectionLabel('personal_info'.tr()),
                        SizedBox(height: 10),
                        _buildEditableCard(
                          icon: Icons.person_outline,
                         label: 'name_label'.tr(),
                         value: profile?['name'] ?? 'not_set'.tr(),
                          isEditing: _editingName,
                          controller: _nameController,
                          onEdit: () => setState(() => _editingName = true),
                          onSave: _saveName,
                          onCancel: () => setState(() => _editingName = false),
                        ),
                        SizedBox(height: 12),
                        _buildInfoCard(icon: Icons.email_outlined, label: 'email_label'.tr(),value: user.email ?? 'not_set'.tr(),),
                        SizedBox(height: 12),
                        _buildInfoCard(
                          icon: Icons.calendar_today_outlined,
                          label: 'joined_label'.tr(),
                          value: user.createdAt.toString().split('T').first,
                        ),


                                        _buildInfoCard(
  icon: Icons.star,
  label:  'quiz_stars_label'.tr(),
 value: 'stars_earned'.tr(args: ['${profile?['points'] ?? 0}']),
),
                      ],
                    ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) => Text(
    label,
    style: TextStyle(color: Colors.white38, fontSize: 12, letterSpacing: 1.5),
  );

  Widget _buildInfoCard({required IconData icon, required String label, required String value}) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withAlpha(12),
        border: Border.all(color: Color(0xFF00CFFF).withAlpha(60)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF00CFFF), size: 20),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: Colors.white38, fontSize: 11)),
              Text(value, style: TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEditableCard({
    required IconData icon, required String label, required String value,
    required bool isEditing, required TextEditingController controller,
    required VoidCallback onEdit, required VoidCallback onSave, required VoidCallback onCancel,
  }) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withAlpha(12),
        border: Border.all(color: Color(0xFF00CFFF).withAlpha(isEditing ? 150 : 60)),
      ),
      child: isEditing
          ? Row(
              children: [
                Icon(icon, color: Color(0xFF00CFFF), size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: controller,
                    autofocus: true,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration.collapsed(
                      hintText: 'enter_name'.tr(),
                      hintStyle: TextStyle(color: Colors.white38),
                    ),
                  ),
                ),
                IconButton(icon: Icon(Icons.check, color: Color(0xFF00CFFF), size: 20), onPressed: onSave),
                IconButton(icon: Icon(Icons.close, color: Colors.white38, size: 20), onPressed: onCancel),
              ],
            )
          : Row(
              children: [
                Icon(icon, color: Color(0xFF00CFFF), size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: TextStyle(color: Colors.white38, fontSize: 11)),
                      Text(value, style: TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
                IconButton(icon: Icon(Icons.edit_outlined, color: Colors.white38, size: 18), onPressed: onEdit),


              ],
            ),
    );
  }
}
