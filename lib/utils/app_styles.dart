import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppStyles {
  // ---------------   Bold (700)  ---------------
  static TextStyle bold48 = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );
  // --------------- Semi Bold (600)  ---------------
  static final TextStyle semiBold12 = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
  // ---
  static final TextStyle semiBold14 = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  // ---
  static final TextStyle semiBold16 = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static final TextStyle semiBold18 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  // ---
  static final TextStyle semiBold20 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  static final TextStyle semiBold22 = GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );
  // ---
  static final TextStyle semiBold24 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  // ---------------  Medium (500/400)  ---------------
  // ---
  static final TextStyle medium12 = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );
  // ---
  static final TextStyle medium14 = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
  // ---
  static final TextStyle medium16 = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  // ---
  static final TextStyle medium18 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );
  // ---
  static final TextStyle medium20 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );
  static final TextStyle medium22 = GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w500,
  );
  // ---------------   Light (300/200/100)  ---------------
  // static const TextStyle light16 = TextStyle(
  //   color: AppColors.gold,
  //   fontSize: 16,
  //   fontWeight: .w300,
  // );
  // static const TextStyle light20 = TextStyle(
  //   color: AppColors.gold,
  //   fontSize: 20,
  //   fontWeight: .w300,
  // );
}
