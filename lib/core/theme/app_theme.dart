import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// राष्ट्रिय प्रजातन्त्र पार्टी — कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति
/// एपको आधिकारिक रङ, फन्ट र युजर इन्टरफेस थिम (UI Theme)

class AppTheme {
  AppTheme._();

  // आधिकारिक रङहरू (राप्रपा झण्डा तथा राष्ट्रिय भाव झल्किने रङ)
  static const Color primaryNavy = Color(0xFF0D2B52);     // गाढा शाही नीलो (विश्वास र स्थिरता)
  static const Color accentGold = Color(0xFFF5A623);      // सुनौलो पहेँलो (उत्साह र समृद्धि)
  static const Color crimsonRed = Color(0xFFC8102E);      // सिम्रिक रातो (राष्ट्रवाद र आपत्कालीन संकेत)
  static const Color backgroundLight = Color(0xFFF4F6F9); // सफा हल्का पृष्ठभूमि
  static const Color surfaceWhite = Color(0xFFFFFFFF);    // कार्ड र फर्मको सेतो रङ
  static const Color textDark = Color(0xFF1A1F36);        // गाढा अक्षर
  static const Color textMuted = Color(0xFF5A657D);       // सहायक अक्षर

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryNavy,
        primary: primaryNavy,
        secondary: accentGold,
        error: crimsonRed,
        surface: surfaceWhite,
      ),
      scaffoldBackgroundColor: backgroundLight,
      textTheme: GoogleFonts.notoSansDevanagariTextTheme().copyWith(
        headlineMedium: GoogleFonts.notoSansDevanagari(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
        titleLarge: GoogleFonts.notoSansDevanagari(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textDark,
        ),
        titleMedium: GoogleFonts.notoSansDevanagari(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
        bodyLarge: GoogleFonts.notoSansDevanagari(
          fontSize: 15,
          color: textDark,
        ),
        bodyMedium: GoogleFonts.notoSansDevanagari(
          fontSize: 14,
          color: textMuted,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryNavy,
        foregroundColor: surfaceWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoSansDevanagari(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: surfaceWhite,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceWhite,
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryNavy,
          foregroundColor: surfaceWhite,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.notoSansDevanagari(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
