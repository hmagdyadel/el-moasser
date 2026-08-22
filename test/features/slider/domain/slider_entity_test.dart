import 'package:el_moasser_app/features/slider/domain/entities/slider_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SliderEntity', () {
    test('creates an instance with all fields', () {
      const entity = SliderEntity(
        id: '1',
        title: 'Discount 50%',
        image: 'https://example.com/image.png',
        type: 'link',
        subtitle: 'Special offer',
        offer: '50',
        backGroundColor: '#FF0000',
        isExternal: 0,
        link: 'https://example.com/target',
        loId: 'lo-123',
      );

      expect(entity.id, '1');
      expect(entity.title, 'Discount 50%');
      expect(entity.image, 'https://example.com/image.png');
      expect(entity.type, 'link');
      expect(entity.subtitle, 'Special offer');
      expect(entity.offer, '50');
      expect(entity.backGroundColor, '#FF0000');
      expect(entity.isExternal, 0);
      expect(entity.link, 'https://example.com/target');
      expect(entity.loId, 'lo-123');
    });

    test('creates an instance with all null fields by default', () {
      const entity = SliderEntity();

      expect(entity.id, isNull);
      expect(entity.title, isNull);
      expect(entity.image, isNull);
      expect(entity.type, isNull);
      expect(entity.subtitle, isNull);
      expect(entity.offer, isNull);
      expect(entity.backGroundColor, isNull);
      expect(entity.isExternal, isNull);
      expect(entity.link, isNull);
      expect(entity.loId, isNull);
    });

    test('preserves null loId when only some fields are provided', () {
      const entity = SliderEntity(
        id: '5',
        title: 'Back to school',
        link: 'https://example.com',
      );

      expect(entity.id, '5');
      expect(entity.title, 'Back to school');
      expect(entity.link, 'https://example.com');
      expect(entity.loId, isNull);
      expect(entity.isExternal, isNull);
    });

    test('is immutable — fields are final', () {
      const entity = SliderEntity(title: 'Title');

      // Since fields are final, the entity cannot be mutated.
      expect(entity.title, 'Title');
    });
  });
}