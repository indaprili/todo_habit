import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _nameController = TextEditingController(text: "Inda");
  final TextEditingController _phoneController = TextEditingController(text: "081234567890");
  final TextEditingController _emailController = TextEditingController(text: "apriliasrimaulinda@gmail.com");
  final TextEditingController _passwordController = TextEditingController(text: "password123");
  final TextEditingController _countryController = TextEditingController(text: "Indonesian/Gresik");
  
  DateTime _selectedDate = DateTime(2004, 4, 30);

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: Theme.of(context).colorScheme.primary, onPrimary: Colors.white, onSurface: Theme.of(context).colorScheme.primary),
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
    final colors = theme.colorScheme;
    String formattedDate = DateFormat('EEE, d MMM yyyy').format(_selectedDate);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.chevron_left, color: colors.primary), onPressed: () => Navigator.pop(context)),
        centerTitle: true,
        title: Text("Edit Profile", style: GoogleFonts.poppins(color: colors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(radius: 50, backgroundImage: AssetImage('assets/images/profile_pic.png'), backgroundColor: Colors.grey, child: Icon(Icons.person, size: 50, color: Colors.white)),
                  Positioned(bottom: 0, right: 0, child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: colors.secondary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)), child: const Icon(Icons.camera_alt, size: 16, color: Colors.white))),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildLabel("Name", colors.primary),
            _buildTextField(_nameController, theme),
            const SizedBox(height: 16),
            _buildLabel("Phone Number", colors.primary),
            _buildTextField(_phoneController, theme, keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildLabel("Email", colors.primary),
            _buildTextField(_emailController, theme, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 16),
            _buildLabel("Password", colors.primary),
            _buildTextField(_passwordController, theme, obscureText: true),
            const SizedBox(height: 16),
            _buildLabel("Date of Birth", colors.primary),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: colors.outline)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(formattedDate, style: GoogleFonts.poppins(color: colors.primary, fontSize: 14)), Icon(Icons.calendar_today_outlined, size: 20, color: colors.primary)]),
              ),
            ),
            const SizedBox(height: 16),
            _buildLabel("Country/Region", colors.primary),
            _buildTextField(_countryController, theme),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile Updated!")));
                },
                style: ElevatedButton.styleFrom(backgroundColor: colors.secondary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), elevation: 0),
                child: Text("Save Change", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text(text, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: color)));
  }

  Widget _buildTextField(TextEditingController controller, ThemeData theme, {bool obscureText = false, TextInputType? keyboardType}) {
    final colors = theme.colorScheme;
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: GoogleFonts.poppins(color: colors.primary),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colors.outline)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: colors.primary, width: 1.5)),
      ),
    );
  }
}