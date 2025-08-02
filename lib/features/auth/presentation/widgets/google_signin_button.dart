import 'package:flutter/material.dart';

class GoogleSigninButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const GoogleSigninButton({required this.onPressed, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.surfaceBright,
        foregroundColor: colorScheme.onSurface,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/google_logo.png', height: 24, width: 24),
          const SizedBox(width: 12),
          const Text(
            "Sign in with Google",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          if (isLoading) ...[
            const SizedBox(width: 10),
            const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
