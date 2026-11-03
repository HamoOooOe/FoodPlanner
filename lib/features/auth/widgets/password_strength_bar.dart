import 'package:flutter/material.dart';
import 'package:foodplanner/core/theme/app_colors.dart';
import 'package:foodplanner/utils/app_sizes.dart';

class PasswordStrengthBar extends StatelessWidget {
  const PasswordStrengthBar({super.key, required this.password});

  final String password;

  int _calculateStrength() {
    if (password.isEmpty) return 0;
    int strength = 0;
    if (password.length >= 6) strength++;
    if (password.length >= 8) strength++;
    if (RegExp(r'[0-9]').hasMatch(password)) strength++;
    if (RegExp(r'[A-Z]').hasMatch(password) ||
        RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) {
      strength++;
    }
    return strength;
  }

  Color _strengthColor(int strength) {
    if (strength <= 1) return AppColors.error;
    if (strength == 2) return AppColors.highlight;
    if (strength == 3) return AppColors.highlight;
    return AppColors.support;
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    final int strength = _calculateStrength();
    final Color activeColor = _strengthColor(strength);
    final Color inactiveColor = Theme.of(context).colorScheme.outlineVariant
        .withValues(alpha: 0.3);

    return Padding(
      padding: EdgeInsets.only(top: AppSizes.xs),
      child: Row(
        children: List<Widget>.generate(4, (int index) {
          final bool isActive = index < strength;
          return Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 2.0),
              decoration: BoxDecoration(
                color: isActive ? activeColor : inactiveColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}
