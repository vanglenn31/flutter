
import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/sitesync/app.dart';

void main() {
  testWidgets('SiteSync app loads successfully',
      (WidgetTester tester) async {

    // Build the SiteSync application
    await tester.pumpWidget(const SiteSyncApp());

    // Verify that the welcome message appears
    expect(find.text('SiteSync'), findsOneWidget);
  });
}
