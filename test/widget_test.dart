import 'package:flutter_test/flutter_test.dart';
import 'package:side_deals/main.dart';

void main() {
  testWidgets('SIDE App loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SideDealsApp());

    // Verify the app loads (SplashScreen shows)
    await tester.pump(const Duration(seconds: 1));
    
    // App should be running
    expect(find.byType(SideDealsApp), findsOneWidget);
  });
}
