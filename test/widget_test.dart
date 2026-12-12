import 'package:flutter_test/flutter_test.dart';

import 'package:mkulima/app.dart';
import 'package:mkulima/core/state/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('onboarding, login and main tabs render', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(signedIn: true);
    state.completeOnboarding();
    await tester.pumpWidget(
      MkulimaApp(state: state, splashDuration: Duration.zero),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Nyumbani'), findsOneWidget);

    for (final tab in ['Kategoria', 'Soko', 'Jamii', 'Wasifu']) {
      await tester.tap(find.text(tab).last);
      await tester.pump(const Duration(milliseconds: 300));
    }
  });
}
