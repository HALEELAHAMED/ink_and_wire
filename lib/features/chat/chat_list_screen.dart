import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/features/auth/app_user.dart';
import 'package:ink_and_wire/features/chat/app_drawer.dart';
import 'package:ink_and_wire/features/chat/chat_screen.dart';
import 'chat_tile.dart';
import 'user_repository.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('ChatListScreen built');
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;
    final userRepo = UserRepository();

    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: AppColors.bgBlack,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.neonGreen.withOpacity(0.85)),
        backgroundColor: AppColors.bgBlack,
        title: Text(
          'INK & WIRE',
          style: GoogleFonts.orbitron(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 3,
            color: AppColors.neonGreen,
            shadows: [
              Shadow(color: AppColors.neonGreen, blurRadius: 12),
              Shadow(
                color: AppColors.neonGreen.withOpacity(0.6),
                blurRadius: 24,
              ),
            ],
          ),
        ),
      ),

      body: StreamBuilder<List<AppUser>>(
        stream: userRepo.getUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No letters yet'));
          }

          final users = snapshot.data!
              .where((user) => user.uid != currentUserId)
              .toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ChatTile(
                uid: user.uid,
                userName: user.userName,
                email: user.email,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(
                        otherUid: user.uid,
                        otherName: user.userName,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
