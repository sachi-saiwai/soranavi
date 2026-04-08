import 'package:flutter_test/flutter_test.dart';

import 'package:soranavi/main.dart';
import 'package:soranavi/services/local_storage_service.dart';

void main() {
  testWidgets('Home shows title and primary action', (WidgetTester tester) async {
    await tester.pumpWidget(
      WeatherRouteApp(storage: LocalStorageService()),
    );

    expect(find.textContaining('Weather Route Planner'), findsWidgets);
    expect(find.text('モデルコースを提案'), findsOneWidget);
  });
}
