import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart'; // Plugin Kalender
import 'package:intl/intl.dart'; // Untuk format tanggal nama bulan

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  // STATE KALENDER
  DateTime _focusedDay = DateTime.now(); // Hari yang sedang dilihat di kalender
  DateTime? _selectedDay = DateTime.now(); // Hari yang diklik user

  // STATE INPUT DATA
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  
  // STATE DROPDOWN
  String _selectedCategory = 'To-do list'; // Default pilihan
  final List<String> _categories = ['To-do list', 'Habit tracker'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER (Tombol Home, Judul, Search, Notif)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context), // Kembali ke Home
                    icon: Icon(Icons.home_outlined, size: 28, color: colors.primary),
                  ),
                  Text(
                    "Calendar",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.search, size: 28, color: colors.primary),
                      const SizedBox(width: 16),
                      Icon(Icons.notifications_none, size: 28, color: colors.primary),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 20),

              // KALENDER REAL-TIME (TableCalendar)
              TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                currentDay: DateTime.now(), // Menandai hari ini
                
                // Format Header Kalender (Bulan & Tahun)
                headerStyle: HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false, // Hilangkan tombol "2 weeks/month"
                  titleTextStyle: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                  leftChevronIcon: Icon(Icons.chevron_left, color: colors.primary),
                  rightChevronIcon: Icon(Icons.chevron_right, color: colors.primary),
                ),

                // Style Kalender
                calendarStyle: CalendarStyle(
                  // Hari Ini
                  todayDecoration: BoxDecoration(
                    color: colors.secondary, // Warna Aksen
                    shape: BoxShape.circle,
                  ),
                  // Hari Terpilih
                  selectedDecoration: BoxDecoration(
                    color: const Color(0xFFFCCD2A), // Kuning (Highlight)
                    shape: BoxShape.circle,
                  ),
                  // Hari Biasa
                  defaultTextStyle: GoogleFonts.poppins(color: colors.primary),
                  weekendTextStyle: GoogleFonts.poppins(color: Colors.redAccent),
                  outsideDaysVisible: false,
                ),

                // Logika Klik Tanggal
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                onPageChanged: (focusedDay) {
                  _focusedDay = focusedDay;
                },
              ),

              const SizedBox(height: 30),

              // DROPDOWN CATEGORY (To-do list / Habit Tracker)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: colors.primary, // Dark Teal Background
                  borderRadius: BorderRadius.circular(30),
                ),
                // DropdownButtonHideUnderline biar garis bawah default hilang
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCategory,
                    dropdownColor: colors.primary, // Warna menu saat dibuka
                    icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    items: _categories.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedCategory = newValue!;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // INPUT TITLE
              TextFormField(
                controller: _titleController,
                style: GoogleFonts.poppins(color: colors.primary),
                decoration: InputDecoration(
                  hintText: "Add title",
                  hintStyle: GoogleFonts.poppins(color: colors.primary.withOpacity(0.6)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: colors.primary),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: colors.primary, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // INPUT DESCRIPTION
              TextFormField(
                controller: _descController,
                maxLines: 5,
                style: GoogleFonts.poppins(color: colors.primary),
                decoration: InputDecoration(
                  hintText: "Add description...",
                  hintStyle: GoogleFonts.poppins(color: colors.primary.withOpacity(0.6)),
                  contentPadding: const EdgeInsets.all(20),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: colors.primary),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: colors.primary, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // CREATE BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi sederhana
                    if (_titleController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please enter a title")),
                      );
                      return;
                    }

                    // Format tanggal menggunakan intl (DateFormat)
                    // Contoh hasil: "Tuesday, 25 August 2025"
                    String formattedDate = DateFormat('EEEE, d MMMM yyyy').format(_selectedDay ?? DateTime.now());

                    // PAKET DATA YANG AKAN DIKIRIM KE HOME PAGE
                    final Map<String, dynamic> newData = {
                      "title": _titleController.text,
                      "category": _selectedCategory, // "To-do list" atau "Habit tracker"
                      "description": _descController.text,
                      "date": formattedDate, // Menggunakan tanggal yang sudah diformat rapi
                      "isCompleted": false,
                      // Jika To-do list, kasih subtitle dummy atau tanggalnya
                      "subtitle": "Due: $formattedDate", 
                    };

                    // KEMBALI KE HOME MEMBAWA DATA
                    Navigator.pop(context, newData);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.tertiary, // Warna Mint Tombol
                    foregroundColor: colors.primary, // Text Color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Create",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}