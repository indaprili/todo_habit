import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';
import 'progress_page.dart';
import 'create_new_task_page.dart'; 
import 'history_page.dart';
import 'profile_page.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final int _selectedIndex = 2;
  String _selectedFilter = 'All'; 

  // Data Dummy
  final List<Map<String, dynamic>> _allItems = [
    {'title': 'Light exercise for 15 minutes', 'type': 'Habit tracker', 'date': 'Wed, 20 Aug 2025', 'statusText': 'Finished', 'isFinished': true},
    {'title': 'Implement new feature / fix bugs', 'type': 'To-do list', 'date': 'Wed, 20 Aug 2025', 'statusText': 'Unfinished', 'isFinished': false},
    {'title': 'Update tasks in Jira', 'type': 'To-do list', 'date': 'Thu, 21 Aug 2025', 'statusText': 'Unfinished', 'isFinished': false},
    {'title': 'Drink 8 glasses of water', 'type': 'Habit tracker', 'date': 'Thu, 21 Aug 2025', 'statusText': 'Finished', 'isFinished': true},
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    Widget page;
    switch (index) {
      case 0: page = const HomePage(); break;
      case 1: page = const ProgressPage(); break;
      case 2: return;
      case 3: page = const HistoryPage(); break;
      case 4: page = const ProfilePage(); break;
      default: return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // Kita tidak butuh isDark lagi untuk logika warna badge, karena warnanya sekarang fix
    
    final filteredList = _selectedFilter == 'All' 
        ? _allItems 
        : _allItems.where((item) => item['type'] == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  Icon(Icons.menu, color: colors.primary),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 45,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: colors.surface.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: colors.primary.withOpacity(0.3)),
                      ),
                      child: Row(children: [Text("Search", style: GoogleFonts.poppins(color: colors.primary.withOpacity(0.6)))]),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.search, color: colors.primary),
                  const SizedBox(width: 16),
                  Icon(Icons.notifications_none, color: colors.primary),
                ],
              ),
            ),

            // Filter Buttons
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24), 
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () async {
                      final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateNewTaskPage()));
                      if (result != null && result is Map<String, dynamic>) {
                        setState(() {
                          _allItems.insert(0, {'title': result['title'], 'type': result['category'], 'date': "Today", 'statusText': "Unfinished", 'isFinished': false});
                        });
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Created: ${result['title']}")));
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: colors.secondary, 
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Row(children: [
                        Text("Create New", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)), 
                        const SizedBox(width: 4), 
                        const Icon(Icons.add, color: Colors.white, size: 16)
                      ]),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildFilterButton("Habit tracker", colors),
                  const SizedBox(width: 12),
                  _buildFilterButton("To-do list", colors),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // List Items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: filteredList.length,
                itemBuilder: (context, index) => _buildTaskCard(filteredList[index], colors),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, _selectedIndex, _onItemTapped),
    );
  }

  Widget _buildFilterButton(String filterName, ColorScheme colors) {
    final isActive = _selectedFilter == filterName;
    return InkWell(
      onTap: () => setState(() => isActive ? _selectedFilter = 'All' : _selectedFilter = filterName),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? colors.secondary : colors.secondary.withOpacity(0.8),
          borderRadius: BorderRadius.circular(20),
          border: isActive ? Border.all(color: Colors.white, width: 1) : null,
        ),
        child: Text(filterName, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 12)),
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> item, ColorScheme colors) {
    final isHabit = item['type'] == 'Habit tracker';
    
    // --- LOGIKA WARNA FIXED (SAMA DI DARK/LIGHT MODE) ---
    Color badgeBgColor;
    Color badgeTextColor;

    if (isHabit) {
      // Habit Tracker: Hijau Tua, Teks Putih
      badgeBgColor = const Color(0xFF366B2B);
      badgeTextColor = Colors.white;
    } else {
      // To-do List: Biru Tua (Dark Teal), Teks Putih (atau Mint Terang)
      // Tidak peduli dark mode atau light mode, warnanya tetap ini.
      badgeBgColor = const Color(0xFF103A57); 
      badgeTextColor = Colors.white; 
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.tertiary.withOpacity(0.5), // Card Background mengikuti tema
        borderRadius: BorderRadius.circular(24)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    item['title'], 
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: colors.primary), 
                    maxLines: 3, 
                    overflow: TextOverflow.ellipsis
                  ),
                ),
              ),
              // BADGE KATEGORI
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeBgColor, 
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Text(
                  item['type'], 
                  style: GoogleFonts.poppins(
                    color: badgeTextColor, 
                    fontSize: 10, 
                    fontWeight: FontWeight.w600
                  )
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildActionRow(Icons.calendar_today_outlined, item['date'], colors),
          const SizedBox(height: 8),
          _buildActionRow(Icons.check_circle_outline, item['statusText'], colors),
          const SizedBox(height: 8),
          _buildActionRow(Icons.remove_circle_outline, "Remove", colors),
        ],
      ),
    );
  }

  Widget _buildActionRow(IconData icon, String text, ColorScheme colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surface.withOpacity(0.4), 
        borderRadius: BorderRadius.circular(30)
      ),
      child: Row(children: [
        Icon(icon, color: colors.primary, size: 20), 
        const SizedBox(width: 16), 
        Text(text, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: colors.primary))
      ]),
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