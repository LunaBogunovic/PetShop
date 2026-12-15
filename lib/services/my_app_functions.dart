import 'package:flutter/material.dart';
import '../consts/app_colors.dart';

class MyAppFunctions {
  MyAppFunctions._();

  static Future<void> showErrorOrWarningDialog({
    required BuildContext context,
    required String subtitle,
    required VoidCallback fct,
    bool isError = true,
  }) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.help_outline,
              color: AppColors.mintDark,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(subtitle)),
          ],
        ),
        actions: [
          if (!isError)
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Ne'),
            ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              fct();
            },
            child: Text(isError ? 'U redu' : 'Da'),
          ),
        ],
      ),
    );
  }
}