import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/features/auth/auth_service.dart';
import 'package:ink_and_wire/features/auth/signup_screen.dart';
import '../../shared/widgets/letter_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Auth service
  final AuthService _authService = AuthService();

  // Login function
  // Future<void> _login() async {
  //   try {
  //     await _authService.signIn(
  //       _emailController.text.trim(),
  //       _passwordController.text.trim(),
  //     );

  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(const SnackBar(content: Text('Login successful')));

  //     // Later we will navigate to home screen here
  //   } on FirebaseAuthException catch (e) {
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text(e.message ?? 'Login failed')));
  //   }
  // }


  Future<void> _login() async {
  try {
    await _authService.login(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Login successful')));

    // Navigate to home screen here
  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(e.message ?? 'Login failed')));
  }
}


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 100),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.black, // inside color
                  side: const BorderSide(
                    color: AppColors.neonGreen, // border color
                    width: 2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                ),
                onPressed: _login,
                child: Text(
                  'JACK IN',
                  style: GoogleFonts.shareTechMono(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                    color: AppColors.neonGreen,
                    shadows: [
                      Shadow(
                        color: AppColors.neonGreen.withOpacity(0.6),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.black, // inside color
                  side: const BorderSide(
                    color: AppColors.neonGreen, // border color
                    width: 2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  );
                },
                child: Text(
                  'BREAK IN',
                  style: GoogleFonts.shareTechMono(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                    color: AppColors.neonGreen,
                    shadows: [
                      Shadow(
                        color: AppColors.neonGreen.withOpacity(0.6),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: AppColors.bgBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            //  crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ACCESS',
                style: GoogleFonts.orbitron(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.2,
                  color: AppColors.neonGreen,
                  shadows: [
                    Shadow(
                      color: AppColors.neonGreen.withOpacity(0.8),
                      blurRadius: 8,
                    ),
                    Shadow(
                      color: AppColors.neonGreen.withOpacity(0.5),
                      blurRadius: 16,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Email
              LetterInput(hint: 'Email address', controller: _emailController),

              const SizedBox(height: 16),

              // Password
              LetterInput(
                hint: 'Password',
                obscure: true,
                controller: _passwordController,
              ),

              const SizedBox(height: 24),

              SizedBox(height: 100),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
