import 'package:flutter/material.dart';
import '../../../../constants/app_colors.dart';

class PhoneKeypad extends StatelessWidget {
  final Function(String) onKeyTap;
  final VoidCallback onBackspace;

  const PhoneKeypad({
    super.key,
    required this.onKeyTap,
    required this.onBackspace,
  });

  Widget numButton(String text, {bool isEnabled = true}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(7.0),
        child: TextButton(
          onPressed: isEnabled ? () => onKeyTap(text) : null,
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 3; i++)
          Row(
            children: List.generate(
              3,
                  (index) => numButton((1 + 3 * i + index).toString()),
            ),
          ),
        Row(
          children: [
            numButton('.', isEnabled: false),
            numButton('0'),
            Expanded(
              flex: 1,
              child: IconButton(
                icon: const Icon(Icons.backspace_outlined),
                onPressed: onBackspace,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
