import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

class CustomDropDown<T> extends StatelessWidget {
  final String hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const CustomDropDown({
    super.key,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      hint: Text(
        hint,
        style: GoogleFonts.shareTechMono(
          fontSize: 13,
          letterSpacing: 1.1,
          color: AppColors.neonGreen,
        ),
      ),
      items: items,
      onChanged: onChanged,
      dropdownColor: AppColors.bgBlack,
      iconEnabledColor: AppColors.neonGreen,
      style: GoogleFonts.shareTechMono(
        fontSize: 14,
        letterSpacing: 1.0,
        color: AppColors.neonGreen,
      ),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.neonGreen),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.neonGreen, width: 1.5),
        ),
      ),
    );
  }
}
