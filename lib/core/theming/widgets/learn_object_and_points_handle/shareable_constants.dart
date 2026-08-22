// ── Shareable Image Layout Constants ─────────────────────────────────────────
// All pixel values are in logical pixels on a 390×390 canvas.

class ShareableConstants {
  ShareableConstants._();

  static const double canvasSize   = 390;

  // Blue container
  static const double containerW    = 172;
  static const double containerH    = 132;
  static const double containerTop  = 80;
  static const double containerLeft = (canvasSize - containerW) / 2; // 109

  // Point box SVG
  static const double pointBoxSize = 90;
  static const double pointBoxTop  = 35;
  static const double pointBoxLeft = (canvasSize - pointBoxSize) / 2; // 150

  // Avatar circle
  static const double avatarSize   = 45;
  static const double avatarTop    = pointBoxTop + pointBoxSize - avatarSize / 2; // 102.5
  static const double avatarLeft   = (canvasSize - avatarSize) / 2;

  // Name & grade — inside the blue container, below the avatar
  static const double avatarBottom = avatarTop + avatarSize; // 147.5
  static const double nameTop      = avatarBottom + 8;       // 155.5
  static const double gradeTop     = nameTop + 24;           // 179.5

  // Title & subtitle — below the blue container
  static const double textTop      = containerTop + containerH + 10; // 222
  static const double subtitleTop  = textTop + 50;                   // 272
}