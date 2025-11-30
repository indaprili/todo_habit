import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart'; // Pastikan import provider ini ada

class CreateNewTaskPage extends StatefulWidget {
  const CreateNewTaskPage({super.key});

  @override
  State<CreateNewTaskPage> createState() => _CreateNewTaskPageState();
}

class _CreateNewTaskPageState extends State<CreateNewTaskPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  
  String _selectedCategory = 'To-do list'; 
  DateTime _selectedDate = DateTime.now();
  String? _selectedSubCategory; 

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor, // Header sesuai tema
              onPrimary: Colors.white,
              onSurface: Theme.of(context).colorScheme.onSurface, // Teks tanggal sesuai tema
            ),
            dialogBackgroundColor: Theme.of(context).scaffoldBackgroundColor, // Background dialog
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    
    String formattedDate = DateFormat('EEE, d MMM yyyy').format(_selectedDate);

    // Warna Teks Input & Dropdown (Putih di Dark Mode, Biru Tua di Light Mode)
    final textColor = isDark ? Colors.white : const Color(0xFF103A57);
    
    // Warna Border Input
    final borderColor = isDark ? Colors.white54 : const Color(0xFF103A57);

    // Warna Dropdown Background
    final dropdownColor = isDark ? const Color(0xFF1E293B) : Colors.white;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          "New Task",
          style: GoogleFonts.poppins(
            color: textColor, 
            fontWeight: FontWeight.bold, 
            fontSize: 18
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- DROPDOWN UTAMA (TIPE TUGAS) ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                // Background dropdown header: Biru Tua di Light Mode, Navy Terang di Dark Mode
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFF103A57),
                borderRadius: BorderRadius.circular(25),
                border: isDark ? Border.all(color: Colors.white24) : null,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  dropdownColor: isDark ? const Color(0xFF1E293B) : const Color(0xFF103A57),
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  style: GoogleFonts.poppins(
                    color: Colors.white, // Teks header selalu putih biar kontras
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  items: ['To-do list', 'Habit tracker'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Center(child: Text(value)),
                    );
                  }).toList(),
                  onChanged: (newValue) => setState(() => _selectedCategory = newValue!),
                ),
              ),
            ),
            
            const SizedBox(height: 20),

            // --- INPUT TITLE ---
            TextFormField(
              controller: _titleController,
              style: GoogleFonts.poppins(color: textColor), // Warna ketikan user
              decoration: _inputDecoration("Add title", textColor, borderColor),
            ),
            
            const SizedBox(height: 16),

            // --- DATE PICKER ---
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: borderColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, color: textColor, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        formattedDate,
                        style: GoogleFonts.poppins(color: textColor, fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            // --- CATEGORY DROPDOWN (SUB-CATEGORY) ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedSubCategory,
                  hint: Text(
                    "Category", 
                    style: GoogleFonts.poppins(color: textColor.withOpacity(0.7))
                  ),
                  dropdownColor: dropdownColor, // Warna menu dropdown saat dibuka
                  isExpanded: true,
                  icon: Icon(Icons.keyboard_arrow_down, color: textColor),
                  items: ['Work', 'Personal', 'Health', 'Finance'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value, 
                        style: GoogleFonts.poppins(color: textColor) // Warna teks item dropdown
                      ),
                    );
                  }).toList(),
                  onChanged: (newValue) => setState(() => _selectedSubCategory = newValue),
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            // --- DESCRIPTION INPUT ---
            TextFormField(
              controller: _descController,
              maxLines: 6,
              style: GoogleFonts.poppins(color: textColor),
              decoration: _inputDecoration("Add description...", textColor, borderColor),
            ),
            
            const SizedBox(height: 30),

            // --- CREATE BUTTON ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_titleController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please add a title"))
                    );
                    return;
                  }
                  Navigator.pop(context, {
                    'title': _titleController.text,
                    'category': _selectedCategory,
                    'date': _selectedDate,
                    'description': _descController.text
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? const Color(0xFF64FFDA) : const Color(0xFFBCE3D6), // Neon di Dark, Mint Pudar di Light
                  foregroundColor: isDark ? Colors.black : const Color(0xFF103A57), // Teks tombol kontras
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, Color textColor, Color borderColor) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(color: textColor.withOpacity(0.7), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: textColor, width: 2),
      ),
    );
  }
}