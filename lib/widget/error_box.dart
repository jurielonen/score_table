import 'package:flutter/material.dart';

class ErrorBox extends StatelessWidget {
  final String title;
  final List<String>? reasons;
  const ErrorBox({
    super.key,
    required this.title,
    this.reasons,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.onErrorContainer,
            ),
          ),
          if (reasons != null)
            ...reasons!.map(
              (reason) => Text(
                '- $reason',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            )
        ],
      ),
    );
  }
}
