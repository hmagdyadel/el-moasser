// ── Shareable Ranking Image Layout Constants ────────────────────────────────
// All pixel values are in logical pixels on a 390×390 canvas.

class ShareableRankingConstants {
  ShareableRankingConstants._();

  static const double canvasSize = 390;

  // Edge constant (matching your project's edge value)
  static const double edge = 16.0;

  // Top ranking text (e.g., "الترتيب #3" / "Ranking #3")
  static const double topTextTop = 40;

  // Ranking columns SVG
  static const double columnsTop = topTextTop + 30 + edge * 0.5; // 30 is approx text height
  static const double columnsWidth = 200;
  static const double columnsHeight = 120;
  static const double columnsLeft = (canvasSize - columnsWidth) / 2;

  // Rank card - positioned directly below columns
  static const double rankCardTop = columnsTop + columnsHeight;
  static const double rankCardWidth = canvasSize - (edge * 2);
  static const double rankCardLeft = edge;
  static const double rankCardPaddingH = edge * 0.8;
  static const double rankCardPaddingV = edge * 0.5;

  // Avatar in rank card
  static const double avatarSize = 44;
  static const double avatarBorderWidth = 2;

  // Your rank text (e.g., "ترتيبك هو المركز #3")
  static const double yourRankTextTop = rankCardTop + 90; // Approximate rank card height

  // Hint text
  static const double hintTextTop = yourRankTextTop + 30;

  // Branding row - 20px from bottom (matching shareable_tree.dart)
  static const double brandingBottom = 20;
}