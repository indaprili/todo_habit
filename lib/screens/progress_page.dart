import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart'; // Import Provider
import 'detail_progress_page.dart';
import 'home_page.dart';
import 'note_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  final int _selectedIndex = 1;

  // Warna Gradient Konsisten
  final List<Color> lightModeGradient = [const Color(0xFFD6EFE2), const Color(0xFF99C7C3), const Color(0xFF7DAEB5)];
  final List<Color> darkModeGradient = [const Color(0xFF1F4E5F), const Color(0xFF163E4D), const Color(0xFF0E2E3B)];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    Widget page;
    switch (index) {
      case 0: page = const HomePage(); break;
      case 1: return;
      case 2: page = const NotePage(); break;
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
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    
    // Warna Teks Header
    final headerTextColor = isDark ? Colors.white : const Color(0xFF103A57);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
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
                            Text("60%", style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: headerTextColor)),
                            Text("Today Habit Complete", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: headerTextColor)),
                          ],
                        ),
                        Icon(Icons.notifications_none_rounded, color: headerTextColor, size: 28),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text("Progress is progress, no\nmatter how small. Keep\ngoing until it’s done.", style: GoogleFonts.poppins(fontSize: 13, color: headerTextColor.withOpacity(0.7), height: 1.4)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Align(alignment: Alignment.centerLeft, child: Text("This Week", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: colors.primary))),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(color: colors.tertiary.withOpacity(0.5), borderRadius: BorderRadius.circular(24)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailProgressPage(title: "Habit tracker", percent: 0.857))),
                      child: Column(
                        children: [
                          Text("Habit tracker", style: GoogleFonts.poppins(color: colors.primary, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          CircularPercentIndicator(
                            radius: 55.0, lineWidth: 10.0, percent: 0.857,
                            center: Text("85,7%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: colors.primary)),
                            progressColor: colors.primary,
                            backgroundColor: colors.surface.withOpacity(0.5),
                            circularStrokeCap: CircularStrokeCap.round,
                          ),
                        ],
                      ),
                    ),
                    Container(height: 100, width: 1, color: colors.outline.withOpacity(0.3)),
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailProgressPage(title: "To-do list", percent: 0.56))),
                      child: Column(
                        children: [
                          Text("To-do list", style: GoogleFonts.poppins(color: colors.primary, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          CircularPercentIndicator(
                            radius: 55.0, lineWidth: 10.0, percent: 0.56,
                            center: Text("56%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: colors.primary)),
                            progressColor: colors.primary,
                            backgroundColor: colors.surface.withOpacity(0.5),
                            circularStrokeCap: CircularStrokeCap.round,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Completion Rate", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: colors.primary)),
                  Row(children: [Text("Weekly", style: GoogleFonts.poppins(fontSize: 12, color: colors.secondary)), Icon(Icons.keyboard_arrow_down, size: 16, color: colors.secondary)]),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 280,
                padding: const EdgeInsets.fromLTRB(12, 24, 24, 10),
                decoration: BoxDecoration(color: colors.tertiary.withOpacity(0.5), borderRadius: BorderRadius.circular(24)),
                child: LineChart(
                  LineChartData(
                    minX: 0, maxX: 6, minY: 0, maxY: 100,
                    gridData: FlGridData(
                      show: true, drawVerticalLine: true, horizontalInterval: 25,
                      getDrawingHorizontalLine: (value) => FlLine(color: colors.surface.withOpacity(0.3), strokeWidth: 1),
                      getDrawingVerticalLine: (value) => FlLine(color: colors.surface.withOpacity(0.3), strokeWidth: 1),
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true, reservedSize: 30, interval: 1,
                          getTitlesWidget: (value, meta) => SideTitleWidget(axisSide: meta.axisSide, space: 8, child: _bottomTitleWidgets(value, colors.primary)),
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true, interval: 25, reservedSize: 35,
                          getTitlesWidget: (value, meta) => Text(value.toInt().toString(), style: GoogleFonts.poppins(color: colors.primary.withOpacity(0.6), fontWeight: FontWeight.w500, fontSize: 12)),
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: const [FlSpot(0, 20), FlSpot(1, 90), FlSpot(2, 35), FlSpot(3, 18), FlSpot(4, 90), FlSpot(5, 18), FlSpot(6, 25)],
                        isCurved: false, color: colors.primary, barWidth: 1.5, isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(radius: 3, color: colors.tertiary, strokeWidth: 1.5, strokeColor: colors.primary),
                        ),
                        belowBarData: BarAreaData(show: false),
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

  Widget _bottomTitleWidgets(double value, Color color) {
    final textStyle = GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 12, color: color.withOpacity(0.6));
    switch (value.toInt()) {
      case 0: return Text('Sun', style: textStyle);
      case 1: return Text('Mon', style: textStyle);
      case 2: return Text('Tue', style: textStyle);
      case 3: return Text('Wed', style: textStyle);
      case 4: return Text('Thu', style: textStyle);
      case 5: return Text('Fri', style: textStyle);
      case 6: return Text('Sat', style: textStyle);
      default: return Text('', style: textStyle);
    }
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