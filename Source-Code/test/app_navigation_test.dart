import 'package:flutter_test/flutter_test.dart';
import 'package:plantsafepet/app.dart';

void main() {
  testWidgets('Home navigation switches to Search and Emergency screens', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    await tester.pumpAndSettle();

    expect(find.text('PlantSafePet'), findsOneWidget);
    expect(find.text('Scan Plant'), findsOneWidget);
    expect(find.text('Search Plant'), findsOneWidget);

    await tester.tap(find.text('Search Plant'));
    await tester.pumpAndSettle();
    expect(find.text('Search Plants (Dog)'), findsOneWidget);

    await tester.tap(find.text('Emergency').last);
    await tester.pumpAndSettle();
    expect(find.text('Emergency Guide'), findsOneWidget);
    expect(find.text('Avoid unverified home remedies'), findsOneWidget);
  });
}
