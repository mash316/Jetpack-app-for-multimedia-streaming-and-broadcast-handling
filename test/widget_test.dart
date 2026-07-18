import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment2/main.dart';

void main() {
  testWidgets('home screen shows the broadcast flow UI', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('App'), findsOneWidget);
    expect(find.text('Select a broadcast type'), findsOneWidget);
    expect(find.text('Proceed'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    expect(find.text('Broadcast Receiver'), findsOneWidget);
    expect(find.text('Image Scale'), findsOneWidget);
    expect(find.text('Video'), findsOneWidget);
    expect(find.text('Audio'), findsOneWidget);
  });
}
