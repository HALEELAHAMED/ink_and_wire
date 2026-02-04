import 'package:flutter/material.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';

const List<List<String>> keyboardRows = [
  ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
  ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
  ['Z', 'X', 'C', 'V', 'B', 'N', 'M'],
];

class CustomKeyboard extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onEnter;

  const CustomKeyboard({
    super.key,
    required this.controller,
    required this.onEnter,
  });

  void _addText(String value) {
    controller.text += value;
  }

  void _backspace() {
    if (controller.text.isNotEmpty) {
      controller.text = controller.text.substring(
        0,
        controller.text.length - 1,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final row in keyboardRows)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row
                .map(
                  (key) => Expanded(
                    child: KeyboardKey(label: key, onTap: () => _addText(key)),
                  ),
                )
                .toList(),
          ),

        // ⬇ Bottom row
        Row(
          children: [
            Expanded(
              child: KeyboardKey(label: 'SPACE', onTap: () => _addText(' ')),
            ),
            Expanded(
              child: KeyboardKey(label: '⌫', onTap: _backspace),
            ),
            Expanded(
              child: KeyboardKey(label: 'ENTER', onTap: onEnter),
            ),
          ],
        ),
      ],
    );
  }
}

class KeyboardKey extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const KeyboardKey({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.neonGreen),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: AppColors.neonGreen,
            fontFamily: 'RobotoMono',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

