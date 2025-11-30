import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';
import 'progress_page.dart';
import 'note_page.dart';
import 'profile_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final int _selectedIndex = 3;
  String _selectedFilter = "All";

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    Widget page;
    switch (index) {
      case 0: page = const HomePage(); break;
      case 1: page = const ProgressPage(); break;
      case 2: page = const NotePage(); break;
      case 3: return;
      case 4: page = const ProfilePage(); break;
      default: return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.menu, color: colors.primary),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          height: 45,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(color: colors.surface.withOpacity(0.5), borderRadius: BorderRadius.circular(30), border: Border.all(color: colors.primary.withOpacity(0.3))),
                          child: Row(children: [Text("Search", style: GoogleFonts.poppins(color: colors.primary.withOpacity(0.6)))]),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.search, color: colors.primary),
                      const SizedBox(width: 16),
                      Icon(Icons.notifications_none, color: colors.primary),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip("All", colors),
                        const SizedBox(width: 10),
                        _buildFilterChip("Today", colors),
                        const SizedBox(width: 10),
                        _buildFilterChip("Category", colors, icon: Icons.keyboard_arrow_down),
                        const SizedBox(width: 10),
                        _buildFilterChip("By date", colors),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _buildDateGroup(date: "24", monthYear: "Aug, 2025", dayName: "Sun", items: [
                    _TimelineItem(title: "Habit tracker", desc: "Lorem ipsum dolor sit amet...", isSuccess: true, colors: colors),
                    _TimelineItem(title: "To-do list", desc: "Lorem ipsum dolor sit amet...", isSuccess: false, colors: colors),
                  ], colors: colors),
                  const SizedBox(height: 30),
                  _buildDateGroup(date: "25", monthYear: "Aug, 2025", dayName: "Mon", items: [
                    _TimelineItem(title: "Habit tracker", desc: "Lorem ipsum dolor sit amet...", isSuccess: true, colors: colors),
                    _TimelineItem(title: "To-do list", desc: "Lorem ipsum dolor sit amet...", isSuccess: false, isLast: true, colors: colors),
                  ], colors: colors),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, _selectedIndex, _onItemTapped),
    );
  }

  Widget _buildFilterChip(String label, ColorScheme colors, {IconData? icon}) {
    final bool isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: isSelected ? colors.primary : colors.secondary, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [Text(label, style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)), if (icon != null) ...[const SizedBox(width: 4), Icon(icon, color: Colors.white, size: 16)]]),
      ),
    );
  }

  Widget _buildDateGroup({required String date, required String monthYear, required String dayName, required List<Widget> items, required ColorScheme colors}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      decoration: BoxDecoration(color: colors.tertiary.withOpacity(0.5), borderRadius: BorderRadius.circular(24)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Text(date, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: colors.primary)),
                Text(monthYear, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 10, color: colors.primary, height: 1)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(border: Border.all(color: colors.primary), borderRadius: BorderRadius.circular(20)),
                  child: Text(dayName, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, color: colors.primary)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(children: items)),
        ],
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
          BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String desc;
  final bool isSuccess;
  final bool isLast;
  final ColorScheme colors;

  const _TimelineItem({required this.title, required this.desc, required this.isSuccess, required this.colors, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    final successGreen = const Color(0xFF366B2B);
    final todoBlue = colors.primary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(width: 12, height: 12, decoration: BoxDecoration(color: isSuccess ? successGreen : todoBlue, shape: BoxShape.circle)),
              Expanded(child: isLast ? const SizedBox() : SizedBox(width: 12, child: CustomPaint(painter: _DashedLinePainter(color: colors.primary.withOpacity(0.5))))),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: colors.surface.withOpacity(0.4), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.3))),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: isSuccess ? successGreen : todoBlue)),
                        const SizedBox(height: 4),
                        Text(desc, style: GoogleFonts.poppins(fontSize: 10, color: colors.primary)),
                      ],
                    ),
                  ),
                  Icon(Icons.copy_all_rounded, size: 16, color: colors.primary.withOpacity(0.6)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  _DashedLinePainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    double dashHeight = 4, dashSpace = 4, startY = 0;
    final paint = Paint()..color = color..strokeWidth = 2;
    double centerX = size.width / 2;
    while (startY < size.height) {
      canvas.drawLine(Offset(centerX, startY), Offset(centerX, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}