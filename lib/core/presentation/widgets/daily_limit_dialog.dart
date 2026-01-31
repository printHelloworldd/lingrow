import 'package:flutter/material.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class DailyLimitDialog extends StatelessWidget {
  final String? message;
  final VoidCallback? onUpgrade;

  const DailyLimitDialog({super.key, this.message, this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange.shade700,
            size: 28,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'The limit has been reached',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message ?? 'You have reached your daily AI request limit.',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: appColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: appColors.surfaceHighlight),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: appColors.secondary),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Your limit will reset tomorrow. Unlimited access with our premium plan is coming soon.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
        if (onUpgrade != null)
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              onUpgrade!();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange.shade700,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Upgrade plan'),
          ),
      ],
    );
  }

  static Future<void> show(
    BuildContext context, {
    String? message,
    VoidCallback? onUpgrade,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          DailyLimitDialog(message: message, onUpgrade: onUpgrade),
    );
  }
}
