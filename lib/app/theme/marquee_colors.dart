import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The Marquee palette (docs/DESIGN.md §1). The app has exactly one theme;
/// widgets use these tokens (or the [ThemeData] built from them), never
/// literal colours.
abstract final class MarqueeColors {
  // ---- Cinema F neon identity (DESIGN.md §1) -----------------------------
  // The five brand colours, kept as their own names so new UI can reach for
  // the raw palette (gradients, glows) without fighting the semantic tokens
  // below, which still carry the names every widget already uses.
  static const navy = Color(0xFF0B1F44);
  static const skyBlue = Color(0xFF00B4FF);
  static const cyan = Color(0xFF00E5FF);
  static const purple = Color(0xFF8A2BE2);
  static const violet = Color(0xFFB388FF);

  /// The Aurora sweep used by drifting backgrounds, glows and gradient
  /// progress fills: sky blue → cyan → purple (DESIGN.md §1).
  static const auroraGradient = [skyBlue, cyan, purple];

  /// App background: almost-black navy, so the aurora glow still reads as
  /// the darkest, richest colour on screen.
  static const night = Color(0xFF060E22);

  /// The player's backdrop behind the video (letterbox bars): true black,
  /// so the bars vanish on OLED screens.
  static const screen = Color(0xFF000000);

  /// Surfaces: panels, sheets, cards, search field.
  static const booth = navy;

  /// Selected or hovered rows, pressed surfaces.
  static const boothRaised = Color(0xFF163A6E);

  /// Material's low surface (`surfaceContainerLow`). It was the bottom bar
  /// and the rail until the floating bar and the top bar (2026-12-08).
  static const navBar = Color(0xFF081633);

  /// Dividers, outlines, progress tracks.
  static const velvet = Color(0xFF1C3A66);

  /// Outlined-button borders, inactive indicators.
  static const velvetStrong = Color(0xFF2C4E86);

  /// Primary text and icons.
  static const cream = Color(0xFFEAF2FF);

  /// Long text (synopsis).
  static const creamSoft = Color(0xFFC6D8F5);

  /// Captions, metadata, inactive navigation.
  static const dust = Color(0xFF8FA8D1);

  /// Decorative only (unwatched episode numerals, disabled). Not for text
  /// that must be read.
  static const dustDim = Color(0xFF51618A);

  /// The one accent: primary actions, active nav, progress, focus, 4K badge.
  static const bulb = cyan;

  /// Pressed or hovered accent.
  static const bulbBright = Color(0xFF80F6FF);

  /// A primary button held down with the mouse (docs/DESKTOP.md §4).
  static const bulbDeep = skyBlue;

  /// The floating tab bar's pill behind the current tab: [bulb] at 14 %
  /// over [booth], kept opaque so it costs no blending (DESIGN.md §5).
  static const bulbGlow = Color(0xFF093B5E);

  /// The pill's 1 dp edge: [bulb] at 30 % over [booth].
  static const bulbEdge = Color(0xFF085A7C);

  /// The floating tab bar's liquid glass: a darkening of [booth] at 36 %
  /// over the page behind, which shows through blurred and vivid
  /// (DESIGN.md §5).
  static const glassTint = Color(0x5C0B1F44);

  /// The selected tab's capsule on the glass: a frosted white sheen at
  /// 10 %, like Apple's, with no border (the glass draws its rim).
  static const glassPill = Color(0x1AFFFFFF);

  /// The floating tab bar's top light: a 1 dp [cream] line at 8 % just
  /// inside the capsule's upper half, as if lit from above (DESIGN.md §5).
  static const rimLight = Color(0x14EAF2FF);

  /// Text and icons on [bulb].
  static const onBulb = Color(0xFF04101F);

  /// Errors only.
  static const ember = Color(0xFFFF5470);
}

/// Spacing scale (multiples of 4) and screen gutters (DESIGN.md §3).
abstract final class MarqueeSpace {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;

  /// The widest a paragraph gets: about 70 characters of `body` (6.7 dp
  /// each on average in English), the synopsis (docs/DESKTOP.md §5.5).
  static const double measure = 500;

  /// The same 70 characters in `bodyLarge`, the synopsis beside a wide
  /// window's large poster.
  static const double measureLarge = 580;

  /// The widest a list you read gets, at the start edge, on a wide window:
  /// episodes, Downloads, the Activity log (docs/DESKTOP.md §5.5). Poster
  /// rows and grids keep the whole width.
  static const double readingWidth = 900;

  /// The widest a page gets, centred on a wide window (DESIGN.md §3): a
  /// title's large header and its About panel fit it without a gap.
  static const double pageWidth = 1280;

  /// The horizontal padding of a page in a window [width] wide: the
  /// [gutter], or more on a wide window, so the page is at most [pageWidth]
  /// in the middle (DESIGN.md §3). The top bar uses it too, so its contents
  /// line up with the page. Scroll views stay as wide as the window and pad
  /// their content with it; rows scroll past it to the window's edges.
  static double pageGutter(double width) =>
      math.max(gutter(width), (width - pageWidth) / 2);

  /// Horizontal screen padding for a given window width.
  static double gutter(double width) => width >= 1200
      ? 48
      : width >= 600
      ? 32
      : 20;
}

/// Corner radii (DESIGN.md §3).
abstract final class MarqueeRadius {
  static const thumb = Radius.circular(6);
  static const poster = Radius.circular(10);
  static const card = Radius.circular(12);
  static const panel = Radius.circular(16);
}
