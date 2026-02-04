import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

class AppFonts {
  static TextStyle heading = GoogleFonts.playfairDisplay(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static TextStyle body = GoogleFonts.courierPrime(fontSize: 16);

  static TextStyle caption = GoogleFonts.libreBaskerville(
    fontSize: 12,
    fontStyle: FontStyle.italic,
  );
}
