import 'package:flutter/material.dart';

import '../src/generated/i18n/intl_strings.dart';
import '../theme/spacer.dart';

class CustomErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;
  final bool isRefreshing;

  const CustomErrorView({
    super.key,
    this.message,
    this.onRetry,
    this.isRefreshing = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            message ?? loc.errorOccurred,
          ),
          if (onRetry != null) ...[
            VSpacer.small,
            AnimatedCrossFade(
              firstChild: FilledButton.tonal(
                onPressed: onRetry,
                child: Text(loc.tryAgain),
              ),
              secondChild: const CircularProgressIndicator.adaptive(),
              duration: const Duration(milliseconds: 200),
              crossFadeState: isRefreshing
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
            ),
          ]
        ],
      ),
    );
  }
}
