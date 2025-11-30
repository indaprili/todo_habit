import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'calendar_page.dart';
import 'progress_page.dart';
import 'note_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Gradient Light Mode (Mint Fresh)
  final List<Color> lightModeGradient = [const Color(0xFFD6EFE2), const Color(0xFF99C7C3), const Color(0xFF7DAEB5)];
  // Gradient Dark Mode (Teal Elegant - Sama seperti Profile Page)
  final List<Color> darkModeGradient = [const Color(0xFF1F4E5F), const Color(0xFF163E4D), const Color(0xFF0E2E3B)];

  List<Map<String, dynamic>> weeklyReminders = [
    {"title": "Submit work progress report", "subtitle": "Less than 1 day left", "isCompleted": false},
    {"title": "Paying electricity tokens", "subtitle": "Less than 2 day left", "isCompleted": false},
    {"title": "Meeting with the project team", "subtitle": "Less than 4 days left", "isCompleted": false},
  ];

  List<Map<String, dynamic>> dailyHabits = [
    {"title": "Drink 8 glasses of water", "category": "Habit tracker", "isCompleted": true},
    {"title": "Light exercise for 15 minutes", "category": "Habit tracker", "isCompleted": true},
    {"title": "Pay bills or top up e-wallet", "category": "To-do list", "isCompleted": true},
    {"title": "Implement new feature / fix bugs", "category": "To-do list", "isCompleted": false},
    {"title": "Update tasks in Jira", "category": "To-do list", "isCompleted": false},
  ];

  Future<void> _openCalendarAndGetData() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const CalendarPage()));
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        if (result['category'] == 'Habit tracker') {
          dailyHabits.add({"title": result['title'], "category": "Habit tracker", "isCompleted": false});
        } else {
          weeklyReminders.insert(0, {"title": result['title'], "subtitle": "New task", "isCompleted": false});
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added new ${result['category']}: ${result['title']}"), backgroundColor: Theme.of(context).colorScheme.secondary, duration: const Duration(seconds: 2)));
    }
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    Widget page;
    switch (index) {
      case 0: return;
      case 1: page = const ProgressPage(); break;
      case 2: page = const NotePage(); break;
      case 3: page = const HistoryPage(); break;
      case 4: page = const ProfilePage(); break;
      default: return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page));
  }

  void _toggleWeekly(int index) => setState(() => weeklyReminders[index]['isCompleted'] = !weeklyReminders[index]['isCompleted']);
  void _toggleDaily(int index) => setState(() => dailyHabits[index]['isCompleted'] = !dailyHabits[index]['isCompleted']);

  double _calculateProgress() {
    if (dailyHabits.isEmpty) return 0.0;
    int completedCount = dailyHabits.where((item) => item['isCompleted'] == true).length;
    return completedCount / dailyHabits.length;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    double progressValue = _calculateProgress();
    int progressPercent = (progressValue * 100).toInt();

    // Warna Teks Header mengikuti kontras gradient
    final headerTextColor = isDark ? Colors.white : const Color(0xFF103A57);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              // ================= HEADER CARD (GRADASI KONSISTEN) =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark ? darkModeGradient : lightModeGradient,
                  ),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Hi, Inda!", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: headerTextColor)),
                            const SizedBox(height: 8),
                            Text("Don't wait for motivation—\nget up and create your own\nreason to move forward.", style: GoogleFonts.poppins(fontSize: 14, color: headerTextColor.withOpacity(0.8), height: 1.4)),
                          ],
                        ),
                        Icon(Icons.notifications_none_rounded, color: headerTextColor, size: 28),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: _openCalendarAndGetData,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: headerTextColor, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("Calendar", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: isDark ? const Color(0xFF103A57) : Colors.white)),
                            const SizedBox(width: 4),
                            Icon(Icons.chevron_right, size: 16, color: isDark ? const Color(0xFF103A57) : Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: colors.tertiary.withOpacity(0.5), borderRadius: BorderRadius.circular(24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Self Reminder", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: colors.primary)),
                    const SizedBox(height: 12),
                    ...List.generate(weeklyReminders.length, (index) {
                      final item = weeklyReminders[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: _buildReminderItem(item["title"], item["subtitle"], item["isCompleted"], () => _toggleWeekly(index), colors),
                      );
                    }),
                    const SizedBox(height: 24),
                    Text("Daily Progress", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: colors.primary)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("You're almost done go ahead!", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: colors.primary.withOpacity(0.8))),
                        Text("$progressPercent%", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: colors.primary)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        minHeight: 10,
                        backgroundColor: colors.surface.withOpacity(0.5),
                        valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(dailyHabits.length, (index) {
                      final habit = dailyHabits[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: _buildHabitItem(title: habit["title"], category: habit["category"], isCompleted: habit["isCompleted"], onTap: () => _toggleDaily(index), colors: colors),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, _selectedIndex, _onItemTapped),
    );
  }

  Widget _buildReminderItem(String title, String subtitle, bool isCompleted, VoidCallback onTap, ColorScheme colors) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: colors.tertiary, borderRadius: BorderRadius.circular(12)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(isCompleted ? Icons.check_box : Icons.check_box_outline_blank, color: colors.primary, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(fontSize: 12, color: colors.primary, decoration: isCompleted ? TextDecoration.lineThrough : null),
                  children: [TextSpan(text: "$title – "), TextSpan(text: subtitle, style: const TextStyle(fontWeight: FontWeight.bold))],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitItem({required String title, required String category, required bool isCompleted, required VoidCallback onTap, required ColorScheme colors}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: colors.tertiary, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
              child: Icon(isCompleted ? Icons.check : Icons.circle, color: isCompleted ? Colors.greenAccent : Colors.transparent, size: 16),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: colors.primary, decoration: isCompleted ? TextDecoration.lineThrough : null)),
                  Text(category, style: GoogleFonts.poppins(fontSize: 11, color: colors.primary.withOpacity(0.6))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}