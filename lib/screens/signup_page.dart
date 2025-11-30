import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Paksa background Mint jika Light Mode
    final bgColor = theme.brightness == Brightness.dark 
        ? theme.scaffoldBackgroundColor 
        : const Color(0xFFD6EFE2); 

    return Scaffold(
      backgroundColor: bgColor, // Pakai background ini
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 33),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              
              // HEADER
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: "Start your journey\nwith ",
                        style: TextStyle(color: colors.primary),
                      ),
                      TextSpan(
                        text: "TodoHabit!",
                        style: TextStyle(color: colors.secondary),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // INPUT NAMA
              _buildLabel("Your Name", colors.primary),
              const SizedBox(height: 8),
              _buildInputBox(
                controller: _nameController,
                hintText: "Enter your full name",
                theme: theme,
              ),

              const SizedBox(height: 16),
              // INPUT EMAIL
              _buildLabel("Email", colors.primary),
              const SizedBox(height: 8),
              _buildInputBox(
                controller: _emailController, 
                isEmail: true,
                hintText: "Enter your email",
                theme: theme,
              ),

              const SizedBox(height: 16),
              // INPUT PASSWORD
              _buildLabel("Password", colors.primary),
              const SizedBox(height: 8),
              _buildInputBox(
                controller: _passwordController, 
                isPassword: true,
                hintText: "Create a password",
                theme: theme,
              ),
              
              // TEKS HELPER PASSWORD
              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("At least 8 characters", style: _helperTextStyle(colors.outline)),
                  Text("At least 1 uppercase", style: _helperTextStyle(colors.outline)),
                  Text("At least 1 number", style: _helperTextStyle(colors.outline)),
                ],
              ),
              
              const SizedBox(height: 30),

              // TOMBOL SIGN UP
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleSignUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.secondary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Sign up",
                    style: GoogleFonts.poppins(
                      fontSize: 16, 
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // SOCIAL LOGIN SECTION
              Row(
                children: [
                  Expanded(child: Divider(color: colors.outline)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "or sign up with",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: colors.outline)),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialIcon(Icons.facebook, Colors.blue, colors.surface),
                  const SizedBox(width: 20),
                  _socialIcon(Icons.g_mobiledata, Colors.red, colors.surface),
                  const SizedBox(width: 20),
                  _socialIcon(Icons.close, colors.onSurface, colors.surface),
                ],
              ),

              const SizedBox(height: 30),

              // FOOTER
              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    children: [
                      TextSpan(
                        text: "Already using TodoHabit? ",
                        style: TextStyle(
                          color: colors.primary,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Let's log in!",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: colors.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _helperTextStyle(Color color) {
    return GoogleFonts.poppins(
      fontSize: 8,
      fontStyle: FontStyle.italic,
      color: color, // Warna hint/outline
      height: 1.5,
    );
  }

  Widget _buildLabel(String text, Color color) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }

  Widget _buildInputBox({
    required TextEditingController controller, 
    bool isPassword = false,
    bool isEmail = false,
    String? hintText, 
    required ThemeData theme,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? !_isPasswordVisible : false,
      style: GoogleFonts.poppins(fontSize: 14, color: theme.colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(color: theme.colorScheme.outline, fontSize: 14),
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        fillColor: theme.colorScheme.surface,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        suffixIcon: isPassword 
          ? IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: theme.colorScheme.outline,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            )
          : null,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Required';
        if (isEmail && !value.contains('@')) return 'Email invalid (@)';
        if (isPassword) {
          if (value.length < 8) return 'Min 8 chars';
          if (!value.contains(RegExp(r'[A-Z]'))) return 'Need 1 uppercase';
          if (!value.contains(RegExp(r'[0-9]'))) return 'Need 1 number';
        }
        return null;
      },
    );
  }

  Widget _socialIcon(IconData icon, Color color, Color bgColor) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
      ),
      child: Icon(icon, color: color, size: 28),
    );
  }
}