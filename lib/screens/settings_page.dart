import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.chevron_left, color: colors.primary), onPressed: () => Navigator.pop(context)),
        centerTitle: true,
        title: Text("Settings", style: GoogleFonts.poppins(color: colors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildSectionHeader(Icons.person_outline, "Account", colors.primary),
            _buildSettingItem("Change Password", colors.secondary),
            _buildSettingItem("Enable two-factor authentication", colors.secondary),
            _buildSettingItem("Verify email/phone number", colors.secondary),
            _buildSettingItem("Manage logged-in devices", colors.secondary),
            const SizedBox(height: 24),
            _buildSectionHeader(Icons.notifications_none, "Notifications", colors.primary),
            _buildSettingItem("App Notification", colors.secondary),
            _buildSettingItem("Set sound/vibration preferences", colors.secondary),
            const SizedBox(height: 24),
            _buildSectionHeader(Icons.folder_outlined, "Data & Storage", colors.primary),
            _buildSettingItem("Manage cache", colors.secondary),
            _buildSettingItem("Backup & restore data", colors.secondary),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(children: [Icon(icon, color: color, size: 22), const SizedBox(width: 10), Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: color))]),
    );
  }

  Widget _buildSettingItem(String text, Color borderColor) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor.withOpacity(0.5))),
      child: Text(text, style: GoogleFonts.poppins(fontSize: 13, color: borderColor, fontWeight: FontWeight.w500)),
    );
  }
}