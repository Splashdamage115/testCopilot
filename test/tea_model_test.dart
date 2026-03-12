import 'package:flutter_test/flutter_test.dart';
import 'package:tea_company/models/tea.dart';

void main() {
  group('Tea model', () {
    test('kTeas list is not empty', () {
      expect(kTeas, isNotEmpty);
    });

    test('all teas have a name, price, and category', () {
      for (final tea in kTeas) {
        expect(tea.name, isNotEmpty);
        expect(tea.price, greaterThan(0));
        expect(tea.category, isNotEmpty);
      }
    });

    test('all teas have at least one benefit', () {
      for (final tea in kTeas) {
        expect(tea.benefits, isNotEmpty);
      }
    });

    test('tea prices are reasonable (between \$1 and \$200)', () {
      for (final tea in kTeas) {
        expect(tea.price, inInclusiveRange(1.0, 200.0));
      }
    });

    test('tea IDs are unique', () {
      final ids = kTeas.map((t) => t.id).toSet();
      expect(ids.length, equals(kTeas.length));
    });
  });
}
