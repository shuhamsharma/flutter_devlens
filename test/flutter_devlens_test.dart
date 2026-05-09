import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_devlens/flutter_devlens.dart';

void main() {
  test('DevLens singleton initialization', () {
    // Basic test to ensure class exists and can be initialized
    // In a real scenario, we'd mock WidgetsBinding
    expect(DevLens.routeObserver, isNotNull);
  });
}
