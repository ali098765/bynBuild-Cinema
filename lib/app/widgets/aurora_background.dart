import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/marquee_colors.dart';

/// A slowly drifting neon backdrop (sky blue → cyan → purple, DESIGN.md §1)
/// behind [child]. It breathes on its own at rest, and scrolling [child]
/// nudges its phase a little further, so panning the page feels like it
/// moves the light rather than just revealing more of it.
///
/// One continuous [AnimationController] drives the glow (no rebuild of
/// [child] itself), and it stops entirely under the system's "reduce
/// motion" setting ([MediaQuery.disableAnimationsOf]).
class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _phase;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _phase = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce != _reduceMotion) {
      _reduceMotion = reduce;
      if (reduce) {
        _phase.stop();
      } else if (!_phase.isAnimating) {
        _phase.repeat();
      }
    }
  }

  @override
  void dispose() {
    _phase.dispose();
    super.dispose();
  }

  /// A scroll bumps the drift forward a little, clamped so a long fling
  /// can't spin it unpleasantly fast.
  bool _onScroll(ScrollNotification n) {
    if (!_reduceMotion && n is ScrollUpdateNotification) {
      final delta = ((n.scrollDelta ?? 0) / 2600).clamp(-0.02, 0.02);
      _phase.value = (_phase.value + delta) % 1.0;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const DecoratedBox(decoration: BoxDecoration(color: MarqueeColors.night)),
      RepaintBoundary(
        child: AnimatedBuilder(
          animation: _phase,
          builder: (context, _) {
            final t = _phase.value * 2 * math.pi;
            return DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.5 * math.cos(t), -0.7 + 0.35 * math.sin(t)),
                  radius: 1.2,
                  colors: const [
                    Color(0x6600B4FF),
                    Color(0x3300E5FF),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.35, 1.0],
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(-0.6 * math.cos(t), 0.8 - 0.3 * math.sin(t)),
                    radius: 1.1,
                    colors: const [
                      Color(0x558A2BE2),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: widget.child,
      ),
    ],
  );
}
