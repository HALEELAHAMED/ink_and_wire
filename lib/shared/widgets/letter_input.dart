import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

class LetterInput extends StatelessWidget {
  final String hint;
  final bool obscure;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextEditingController controller;

  const LetterInput({
    super.key,
    required this.hint,
    required this.controller,
    this.readOnly = false,
    this.obscure = false,
    this.onTap,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      obscureText: obscure,
      cursorColor: AppColors.neonGreen,
      style: GoogleFonts.shareTechMono(
        fontSize: 14,
        letterSpacing: 1.0,
        color: AppColors.neonGreen,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.neonGreen),
        suffixIcon: suffixIcon,
        suffixIconColor: AppColors.neonGreen,

        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.neonGreen),
        ),

        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.neonGreen, width: 1.5),
        ),

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.neonGreen),
        ),
      ),
    );
  }
}
