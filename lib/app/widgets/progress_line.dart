
import 'package:material_ui/material_ui.dart';

import '../theme/marquee_colors.dart';

/// How much was watched: a 3 px bar on a `velvet` track.
class ProgressLine extends StatefulWidget {
  const ProgressLine({
    super.key,
    required this.value,
    this.track = MarqueeColors.velvet,
    this.color = MarqueeColors.bulb,
  });

  final double value;
  final Color track;
  final Color color;

  @override
  State<ProgressLine> createState() => _ProgressLineState();
}

class _ProgressLineState extends State<ProgressLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift;
  bool _reduceMotion = false;

  bool get _gradientFill => widget.color == MarqueeColors.bulb;

  @override
  void initState() {
    super.initState();

    _drift = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    _syncDrift();
  }

  @override
  void didUpdateWidget(covariant ProgressLine oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncDrift();
  }

  void _syncDrift() {
    if (_gradientFill && !_reduceMotion) {
      if (!_drift.isAnimating) {
        _drift.repeat(reverse: true);
      }
    } else if (_drift.isAnimating) {
      _drift.stop();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 3,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.track,
            borderRadius: const BorderRadius.all(Radius.circular(2)),
          ),
          child: FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: widget.value.clamp(0.0, 1.0),
            child: _gradientFill
                ? AnimatedBuilder(
                    animation: _drift,
                    builder: (context, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: MarqueeColors.auroraGradient,
                          begin: Alignment(
                            -1.6 + _drift.value * 1.2,
                            0,
                          ),
                          end: Alignment(
                            0.4 + _drift.value * 1.2,
                            0,
                          ),
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(2)),
                      ),
                    ),
                  )
                : DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.color,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(2)),
                    ),
                  ),
          ),
        ),
      );
}
