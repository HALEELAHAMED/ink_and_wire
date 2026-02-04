import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

class CustomCalender extends StatelessWidget {
  final String hint;
  final TextEditingController controller;

  const CustomCalender({
    super.key,
    required this.hint,
    required this.controller,
  });

  Future<void> _pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.neonGreen,
              onPrimary: Colors.black,
              surface: Colors.black,
              onSurface: AppColors.neonGreen,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      controller.text =
          '${pickedDate.day.toString().padLeft(2, '0')}-'
          '${pickedDate.month.toString().padLeft(2, '0')}-'
          '${pickedDate.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: () => _pickDate(context),
      cursorColor: AppColors.neonGreen,
      style: GoogleFonts.shareTechMono(
        fontSize: 14,
        letterSpacing: 1.0,
        color: AppColors.neonGreen,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.neonGreen),
        suffixIcon: const Icon(
          Icons.calendar_month,
          color: AppColors.neonGreen,
        ),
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
