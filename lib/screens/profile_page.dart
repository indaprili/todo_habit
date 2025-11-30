import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'home_page.dart';
import 'progress_page.dart';
import 'note_page.dart';
import 'history_page.dart';
import 'edit_profile_page.dart';
import 'settings_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final int _selectedIndex = 4;

  // Gradient Light Mode (Mint Fresh)
  final List<Color> lightModeGradient = [
    const Color(0xFFD6EFE2), 
    const Color(0xFF99C7C3), 
    const Color(0xFF7DAEB5), 
  ];

  // Gradient Dark Mode (Navy Elegant)
  final List<Color> darkModeGradient = [
    const Color(0xFF1F4E5F), 
    const Color(0xFF163E4D), 
    const Color(0xFF0E2E3B), 
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    Widget page;
    switch (index) {
      case 0: page = const HomePage(); break;
      case 1: page = const ProgressPage(); break;
      case 2: page = const NotePage(); break;
      case 3: page = const HistoryPage(); break;
      case 4: return;
      default: return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page));
  }

  void _showThemeSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Choose Theme", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildThemeOption(context, "System Default", ThemeMode.system, Icons.smartphone),
              _buildThemeOption(context, "Light Mode", ThemeMode.light, Icons.wb_sunny),
              _buildThemeOption(context, "Dark Mode", ThemeMode.dark, Icons.nights_stay),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThemeOption(BuildContext context, String title, ThemeMode mode, IconData icon) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isSelected = themeProvider.themeMode == mode;
    return ListTile(
      leading: Icon(icon, color: isSelected ? Theme.of(context).primaryColor : null),
      title: Text(title, style: GoogleFonts.poppins(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () {
        themeProvider.setTheme(mode);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    final colors = theme.colorScheme;

    final cardTextColor = isDark ? Colors.white : const Color(0xFF103A57);

    // LOGIKA WARNA KOTAK MENU
    // Light Mode: Putih
    // Dark Mode: Sama dengan background (Transparan/Menyatu)
    final menuBoxColor = isDark ? theme.scaffoldBackgroundColor : Colors.white;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 10),
              
              // KARTU PROFIL (Gradient)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark ? darkModeGradient : lightModeGradient,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage('assets/images/profile_pic.png'),
                      backgroundColor: Colors.white30,
                      child: Icon(Icons.person, size: 50, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Inda", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: cardTextColor)),
                        const SizedBox(width: 6),
                        Icon(Icons.verified, color: cardTextColor, size: 20),
                      ],
                    ),
                    Text(
                      "apriliasrimaulinda@gmail.com",
                      style: GoogleFonts.poppins(fontSize: 12, color: cardTextColor.withOpacity(0.7)),
                    ),
                    const SizedBox(height: 24),
                    IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatItem("Streak", "6 Days", Icons.local_fire_department, Colors.deepOrange, cardTextColor),
                          VerticalDivider(color: cardTextColor.withOpacity(0.3), thickness: 1, width: 30),
                          _buildStatItem("Level & XP", "30 (2408 xp)", null, null, cardTextColor),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // KOTAK MENU (OUTLINE HILANG)
              Container(
                decoration: BoxDecoration(
                  color: menuBoxColor, 
                  borderRadius: BorderRadius.circular(16),
                  // BORDER SUDAH DIHAPUS (NULL) AGAR POLOS
                  border: null, 
                ),
                child: Column(
                  children: [
                    _buildMenuTile(Icons.edit_outlined, "Edit profile", colors.primary, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfilePage()))),
                    _buildDivider(colors.primary),
                    _buildMenuTile(Icons.settings_outlined, "Settings", colors.primary, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()))),
                    _buildDivider(colors.primary),
                    _buildMenuTile(isDark ? Icons.nights_stay_outlined : Icons.wb_sunny_outlined, "Themes", colors.primary, onTap: () => _showThemeSelector(context)),
                    _buildDivider(colors.primary),
                    _buildMenuTile(Icons.share_outlined, "Share app", colors.primary, onTap: () {}),
                    _buildDivider(colors.primary),
                    _buildMenuTile(Icons.info_outline, "Application info", colors.primary, onTap: () {}),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              
              // TOMBOL LOGOUT
              SizedBox(
                width: 140, height: 45,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF4D4D),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        "Log out",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, _selectedIndex, _onItemTapped),
    );
  }

  Widget _buildStatItem(String title, String value, IconData? icon, Color? iconColor, Color textColor) {
    return Column(
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: textColor)),
        const SizedBox(height: 4),
        Row(
          children: [
            if (icon != null) ...[Icon(icon, color: iconColor, size: 24), const SizedBox(width: 4)],
            Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
          ],
        )
      ],
    );
  }

  Widget _buildMenuTile(IconData icon, String title, Color color, {required VoidCallback onTap}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(icon, color: color, size: 22),
      title: Text(title, style: GoogleFonts.poppins(fontSize: 14, color: color, fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.chevron_right, color: color.withOpacity(0.5), size: 20),
      onTap: onTap,
    );
  }

  Widget _buildDivider(Color color) {
    return Divider(color: color.withOpacity(0.15), height: 1, thickness: 1);
  }

  Widget _buildBottomBar(BuildContext context, int currentIndex, Function(int) onTap) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(color: theme.cardColor, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))]),
      child: BottomNavigationBar(
        backgroundColor: theme.cardColor, elevation: 0, type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.secondary, unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 10),
        currentIndex: currentIndex, onTap: onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.note_alt_outlined), label: 'Note'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}