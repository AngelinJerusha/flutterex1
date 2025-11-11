import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Import your app
import 'package:quotes_lab/main.dart';

void main() {
  testWidgets('QuotesLabApp shows app bar title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const QuotesLabApp());

    // Allow frames to settle (useful when MaterialApp/theme loads).
    await tester.pumpAndSettle();

    // Verify that the AppBar title is displayed.
    expect(find.text('Quotes Lab — Widgets & Layouts'), findsOneWidget);

    // Verify that the BottomNavigationBar is present (List / Grid).
    expect(find.byIcon(Icons.view_list), findsOneWidget);
    expect(find.byIcon(Icons.grid_view), findsOneWidget);
  });
}
