import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Variable buat ngatur password kelihatan atau nggak
  bool _isPasswordVisible = false; 

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    
    // Tentukan background color manual agar tetap Mint di halaman Login
    // Jika dark mode aktif, gunakan warna background dark dari tema, jika light mode paksa Mint
    final bgColor = theme.brightness == Brightness.dark 
        ? theme.scaffoldBackgroundColor 
        : const Color(0xFFD6EFE2); // Mint Green

    return Scaffold(
      backgroundColor: bgColor, // Pakai background khusus ini
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 33),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 99),

                // TITLE
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: "Welcome to ",
                        style: TextStyle(color: colors.primary),
                      ),
                      TextSpan(
                        text: "TodoHabit",
                        style: TextStyle(color: colors.secondary),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 5),

                // SUBTITLE
                Text(
                  "Plan your day, track your habits,\nand reach your goals.",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: colors.primary.withOpacity(0.8),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 40),

                // INPUT EMAIL
                _buildLabel("E-mail", colors.primary),
                const SizedBox(height: 8),
                _buildInputBox(
                  controller: _emailController,
                  isEmail: true,
                  hintText: "Enter your email",
                  theme: theme,
                ),

                const SizedBox(height: 20),

                // INPUT PASSWORD
                _buildLabel("Password", colors.primary),
                const SizedBox(height: 8),
                _buildInputBox(
                  controller: _passwordController,
                  isPassword: true,
                  hintText: "Enter your password",
                  theme: theme,
                ),

                // FORGOT PASSWORD
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      "Forgot Password?",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        fontWeight: FontWeight.w400,
                        color: colors.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.secondary,
                      foregroundColor: Colors.white, // Text putih
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Log in",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // SOCIAL DIVIDER
                Row(
                  children: [
                    Expanded(child: Divider(color: colors.outline)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "or login with",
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

                const SizedBox(height: 40),

                // FOOTER
                Center(
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                      ),
                      children: [
                        TextSpan(
                          text: "New to TodoHabit? ",
                          style: TextStyle(
                            color: colors.primary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.baseline,
                          baseline: TextBaseline.alphabetic,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/signup');
                            },
                            child: Text(
                              "Let's get started!",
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
      ),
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
        // Padding 16px agar tinggi kolom seragam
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
        if (isPassword && value.isEmpty) return 'Required';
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