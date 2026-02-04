import 'package:flutter/material.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/core/typography/app_fonts.dart';

class InkLogo extends StatefulWidget {
  const InkLogo({super.key});

  @override
  State<InkLogo> createState() => _InkLogoState();
}

class _InkLogoState extends State<InkLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'INK & WIRE',
            style: AppFonts.heading.copyWith(
              fontSize: 32,
              letterSpacing: 2,
              color: AppColors.inkBrown,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Conversations, the old way.',
            style: AppFonts.caption.copyWith(color: AppColors.rust),
          ),
        ],
      ),
    );
  }
}
