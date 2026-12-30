import 'package:flutter_test/flutter_test.dart';
import 'package:omni_notes/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App starts with empty lists', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    // The default 800x600 test window uses the desktop layout.
    expect(find.text('Notes'), findsOneWidget);
    expect(find.text('No Reminders'), findsOneWidget);
  });
}
