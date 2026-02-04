import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'SYSTEM MENU',
                style: GoogleFonts.shareTechMono(
                  fontSize: 16,
                  letterSpacing: 2,
                  color: AppColors.neonGreen,
                  shadows: [
                    Shadow(
                      color: AppColors.neonGreen.withOpacity(0.6),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),

            Divider(
              color: AppColors.neonGreen.withOpacity(0.3),
              thickness: 1,
            ),

            //Logout Button
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: AppColors.neonGreen,
              ),
              title: Text(
                'DISCONNECT',
                style: GoogleFonts.shareTechMono(
                  color: AppColors.neonGreen,
                  letterSpacing: 1.6,
                ),
              ),
              onTap: () async {
                Navigator.pop(context); // close drawer
                await FirebaseAuth.instance.signOut();
              },
            ),

            const Spacer(),

            //Footer
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Ink & Wire v1.0',
                style: GoogleFonts.shareTechMono(
                  fontSize: 11,
                  color: AppColors.neonGreen.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
