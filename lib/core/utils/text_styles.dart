import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyles {
  // headings
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
  );

  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  // body text
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
  );

  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  // button text
  static TextStyle buttonLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static TextStyle buttonMedium = GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static TextStyle buttonSmall = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // label text
  static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // Helper functions for color variations
  // Permite copiar un estilo de texto cambiando solo el color, dejando el resto de propiedades igual
  static TextStyle itemTitle(bool isDark) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: isDark ? Colors.white : Colors.black,
    );
  }

  static TextStyle itemSubtitle(bool isDark) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: isDark ? Colors.grey[400] : Colors.grey[600],
    );
  }

  static TextStyle sectionTitle(bool isDark) {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: isDark ? Colors.white : Colors.black,
    );
  }

  static TextStyle h1WithColor(Color color) {
    return h1.copyWith(color: color);
  }

  static TextStyle h2WithColor(Color color) {
    return h2.copyWith(color: color);
  }

  static TextStyle h3WithColor(Color color) {
    return h3.copyWith(color: color);
  }

  static TextStyle bodyLargeWithColor(Color color, {FontWeight? fontWeight}) {
    return bodyLarge.copyWith(color: color, fontWeight: fontWeight);
  }

  static TextStyle bodyMediumWithColor(Color color, {FontWeight? fontWeight}) {
    return bodyMedium.copyWith(color: color);
  }

  static TextStyle bodySmallWithColor(Color color, {FontWeight? fontWeight}) {
    return bodySmall.copyWith(color: color);
  }

  static TextStyle buttonLargeWithColor(Color color) {
    return buttonLarge.copyWith(color: color);
  }

  static TextStyle buttonMediumWithColor(Color color) {
    return buttonMedium.copyWith(color: color);
  }

  static TextStyle buttonSmallWithColor(Color color) {
    return buttonSmall.copyWith(color: color);
  }

  static TextStyle labelMediumWithColor(Color color) {
    return labelMedium.copyWith(color: color);
  }

  static TextStyle withColor(TextStyle textStyle, Color color) {
    return textStyle.copyWith(color: color);
  }

  static TextStyle withWeight(TextStyle textStyle, FontWeight weight) {
    return textStyle.copyWith(fontWeight: weight);
  }
}
