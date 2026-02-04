import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ink_and_wire/shared/widgets/custom_calender.dart';
import 'package:ink_and_wire/shared/widgets/custom_drop_down.dart';
import 'auth_service.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/letter_input.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  final TextEditingController dobController = TextEditingController();

  final TextEditingController _nameController = TextEditingController();
  String? selectedMode;

  // Future<void> _signup() async {
  //   try {
  //     await _authService.signUp(
  //       _emailController.text.trim(),
  //       _passwordController.text.trim(),
  //     );

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Account created successfully')),
  //     );

  //     Navigator.pop(context); // Go back to Login screen
  //   } on FirebaseAuthException catch (e) {
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text(e.message ?? 'Signup failed')));
  //   }
  // }

  Future<void> _signup() async {
  if (selectedMode == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please select gender')),
    );
    return;
  }

  await _authService.signUp(
    email: _emailController.text.trim(),
    password: _passwordController.text.trim(),
    name: _nameController.text.trim(),
    dob: dobController.text.trim(),
    gender: selectedMode!,
  );

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Account created successfully')),
  );

  Navigator.pop(context);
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
      backgroundColor: AppColors.bgBlack,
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
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'ACCESS',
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
                onPressed: _signup,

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
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                'Break IN',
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

              LetterInput(hint: 'Full Name', controller: _nameController),

              const SizedBox(height: 16),
              CustomCalender(hint: 'Date of Birth', controller: dobController),

              const SizedBox(height: 16),

              CustomDropDown<String>(
                hint: 'Gender',
                value: selectedMode,
                items: const [
                  DropdownMenuItem(value: 'male', child: Text('Male')),
                  DropdownMenuItem(value: 'female', child: Text('Female')),
                ],
                onChanged: (value) {
                  selectedMode = value;
                },
              ),
              const SizedBox(height: 16),
              LetterInput(hint: 'Email address', controller: _emailController),

              const SizedBox(height: 16),

              LetterInput(
                hint: 'Password',
                obscure: true,
                controller: _passwordController,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
