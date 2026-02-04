import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

class ChatTile extends StatelessWidget {
  final String uid;
  final String email;
  final String userName;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.uid,
    required this.email,
    required this.onTap,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.neonGreen, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.neonGreen.withOpacity(0.4),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.neonGreen, width: 1.2),
              ),
              child: const Icon(Icons.person, color: AppColors.neonGreen),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                userName,
                style: GoogleFonts.shareTechMono(
                  color: AppColors.neonGreen,
                  fontSize: 14,
                  letterSpacing: 1.1,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Right-side text (time / status)
            Text(
              '9m',
              style: GoogleFonts.shareTechMono(
                color: AppColors.neonGreen.withOpacity(0.7),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
