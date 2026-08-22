/// Pure domain entity for a slider/ad item.
///
/// This class has no dependencies on Flutter, JSON serialization, or any
/// data-layer concerns. It represents the business concept of a slider
/// that can be displayed to the user.
class SliderEntity {
  final String? id;
  final String? title;
  final String? image;
  final String? type;
  final String? subtitle;
  final String? offer;
  final String? backGroundColor;
  final int? isExternal;
  final String? link;

  /// Learning-object id for ads that open a real activity. When present the ad
  /// goes through the learning-object handler, so time spent and points are
  /// handled exactly as they are for a learning object opened from the library.
  final String? loId;

  const SliderEntity({
    this.id,
    this.title,
    this.image,
    this.type,
    this.subtitle,
    this.offer,
    this.backGroundColor,
    this.isExternal,
    this.link,
    this.loId,
  });
}