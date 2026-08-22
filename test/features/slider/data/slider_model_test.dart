import 'package:el_moasser_app/features/slider/data/models/slider_model.dart';
import 'package:el_moasser_app/features/slider/domain/entities/slider_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SliderModel (DTO)', () {
    const json = {
      'id': '1',
      'title': 'Discount 50%',
      'image': 'https://example.com/image.png',
      'type': 'link',
      'subTitle': 'Special offer',
      'offer': '50',
      'backGroundColor': '#FF0000',
      'isExternal': 0,
      'link': 'https://example.com/target',
      'loId': 'lo-123',
    };

    test('fromJson parses all fields correctly', () {
      final model = SliderModel.fromJson(json);

      expect(model.id, '1');
      expect(model.title, 'Discount 50%');
      expect(model.image, 'https://example.com/image.png');
      expect(model.type, 'link');
      expect(model.subtitle, 'Special offer');
      expect(model.offer, '50');
      expect(model.backGroundColor, '#FF0000');
      expect(model.isExternal, 0);
      expect(model.link, 'https://example.com/target');
      expect(model.loId, 'lo-123');
    });

    test('fromJson handles missing optional fields as null', () {
      final model = SliderModel.fromJson({'id': '2'});

      expect(model.id, '2');
      expect(model.title, isNull);
      expect(model.image, isNull);
      expect(model.type, isNull);
      expect(model.subtitle, isNull);
      expect(model.offer, isNull);
      expect(model.backGroundColor, isNull);
      expect(model.isExternal, isNull);
      expect(model.link, isNull);
      expect(model.loId, isNull);
    });

    test('toJson serializes with subTitle key (not subtitle)', () {
      final model = SliderModel(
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

      final serialized = model.toJson();
      expect(serialized['id'], '1');
      expect(serialized['title'], 'Discount 50%');
      expect(serialized['subTitle'], 'Special offer');
      expect(serialized.containsKey('subtitle'), isFalse);
      expect(serialized['offer'], '50');
      expect(serialized['loId'], 'lo-123');
    });

    test('fromJson toJson round trip preserves all fields', () {
      final model = SliderModel.fromJson(json);
      final serialized = model.toJson();

      expect(serialized['id'], json['id']);
      expect(serialized['title'], json['title']);
      expect(serialized['image'], json['image']);
      expect(serialized['type'], json['type']);
      expect(serialized['subTitle'], json['subTitle']);
      expect(serialized['offer'], json['offer']);
      expect(serialized['backGroundColor'], json['backGroundColor']);
      expect(serialized['isExternal'], json['isExternal']);
      expect(serialized['link'], json['link']);
      expect(serialized['loId'], json['loId']);
    });

    test('toEntity maps DTO to pure domain entity', () {
      final model = SliderModel.fromJson(json);
      final entity = model.toEntity();

      expect(entity, isA<SliderEntity>());
      expect(entity.id, '1');
      expect(entity.title, 'Discount 50%');
      expect(entity.subtitle, 'Special offer');
      expect(entity.loId, 'lo-123');
      expect(entity.link, 'https://example.com/target');
    });

    test('fromEntity maps domain entity to DTO', () {
      const entity = SliderEntity(
        id: '7',
        title: 'Welcome Offer',
        image: 'https://example.com/welcome.png',
        type: 'screen',
        subtitle: 'New users only',
        offer: '20',
        backGroundColor: '#00FF00',
        isExternal: 1,
        link: 'promo',
        loId: 'lo-77',
      );

      final model = SliderModel.fromEntity(entity);

      expect(model.id, '7');
      expect(model.title, 'Welcome Offer');
      expect(model.image, 'https://example.com/welcome.png');
      expect(model.type, 'screen');
      expect(model.subtitle, 'New users only');
      expect(model.offer, '20');
      expect(model.backGroundColor, '#00FF00');
      expect(model.isExternal, 1);
      expect(model.link, 'promo');
      expect(model.loId, 'lo-77');

      final entityBack = model.toEntity();
      expect(entityBack.id, entity.id);
      expect(entityBack.title, entity.title);
      expect(entityBack.subtitle, entity.subtitle);
      expect(entityBack.loId, entity.loId);
    });
  });
}