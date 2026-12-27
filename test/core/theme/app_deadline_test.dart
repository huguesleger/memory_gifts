import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/core/theme/app_deadline.dart';

void main() {
  test('a deadline is urgent under 30 days', () {
    expect(AppDeadline.of(0), isA<UrgentDeadline>());
    expect(AppDeadline.of(29), isA<UrgentDeadline>());
    expect(AppDeadline.of(30), isA<DistantDeadline>());
  });
}
