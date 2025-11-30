import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system; 

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      return WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  void setTheme(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  // =================== PALET WARNA BRAND ===================
  static const Color mintLight = Color(0xFFCEE5D6);  
  static const Color mintMedium = Color(0xFFA9D3C5); 
  static const Color tealAccent = Color(0xFF307B8E); 
  
  static const Color navyDark = Color(0xFF103A57);   // Background Utama Dark Mode
  static const Color bitDongker = Color(0xFF0A2540); // "Bit Dongker" (Navy Lebih Gelap/Pekat) untuk Navbar
  
  static const Color greenSuccess = Color(0xFF366B2B); 
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // --- LIGHT THEME (BACKGROUND PUTIH) ---
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    // REVISI: Background jadi PUTIH (bukan Mint lagi)
    scaffoldBackgroundColor: white, 
    
    primaryColor: tealAccent, 
    // Untuk Light Mode, Navbar (cardColor) biasanya Putih atau Mint Pudar. 
    cardColor: white, 
    
    colorScheme: const ColorScheme.light(
      surface: white,        
      primary: navyDark,     // Teks Utama
      secondary: tealAccent, // Aksen
      tertiary: mintMedium,  
      outline: Colors.grey,
    ),
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: navyDark,
      displayColor: navyDark,
    ),
    useMaterial3: true,
  );

  // --- DARK THEME (NAVY DARK + NAVBAR BIT DONGKER) ---
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    // REVISI: Yang lain (Background) pakai NAVY DARK (103A57)
    scaffoldBackgroundColor: navyDark, 
    
    primaryColor: mintMedium, 
    cardColor: bitDongker, 

    colorScheme: const ColorScheme.dark(
      surface: bitDongker, // Kartu/Navbar pakai Bit Dongker
      primary: white, // Teks Putih
      secondary: mintMedium, // Aksen Mint
      tertiary: tealAccent,
      outline: Colors.white54,
    ),
    
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
      bodyColor: white,
      displayColor: white,
    ),
    useMaterial3: true,
  );
}