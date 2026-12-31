import 'package:flutter_test/flutter_test.dart';

import 'package:plantsafepet/app.dart';

void main() {
  testWidgets('App shell renders PlantSafePet home and navigation', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('PlantSafePet'), findsOneWidget);
    expect(find.text('Scan Plant'), findsOneWidget);
    expect(find.text('Search Plant'), findsOneWidget);
    expect(find.text('Emergency'), findsWidgets);
  });
}
