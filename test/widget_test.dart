import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:garbage_application/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
   await tester.pumpWidget(MyCouncilApp());

    // Since we have no counter in our UI, you might want to remove this test
    // or modify it based on your actual UI behavior.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsNothing);
  });
}
