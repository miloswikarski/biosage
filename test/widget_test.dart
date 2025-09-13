import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/main.dart';

void main() {
  testWidgets('App boots and shows home content', (tester) async {
    await tester.pumpWidget(BioSageApp(key: bioSageAppKey));

    // Pump a few frames to let the app initialize
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // Look for the app bar title "Today" instead of the app title
    expect(find.text('Today'), findsOneWidget);
  });
}
