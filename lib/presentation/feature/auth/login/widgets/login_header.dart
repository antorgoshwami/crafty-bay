import 'package:crafty_bay/core/app_assets.dart';
import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      children: [
        SvgPicture.asset(
          AppAssets.logo,
          width: 100,
          height: 100,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 24),
        Text(
          AppStrings.welcomeBack,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: c.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppStrings.enterEmailPrompt,
          style: TextStyle(fontSize: 13, color: c.textSecondary),
        ),
      ],
    );
  }
}
