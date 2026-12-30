import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'theme/marquee_colors.dart';
import 'theme/marquee_text.dart';

/// Minimal startup screen without the mark, keeping only error/retry if startup fails.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, this.onRetry});

  /// Set when startup failed.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final retry = onRetry;
    if (retry == null) {
      return const Scaffold(body: SizedBox.shrink());
    }

    final l10n = AppLocalizations.of(context);
    final text = MarqueeText.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.startupFailed,
              style: text.title.copyWith(color: MarqueeColors.cream),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: MarqueeSpace.l),
            FilledButton(onPressed: retry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
