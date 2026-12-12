import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mercado_mobprog/main.dart';
import 'package:mercado_mobprog/widgets/custom_info.dart';
import 'package:mercado_mobprog/widgets/post_card.dart';

void main() {
  testWidgets('Mercado Connect opens the feed and notifications', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Mercado Connect'), findsOneWidget);
    expect(find.byType(PostCard), findsWidgets);
    expect(find.text('Princess Nicole Mercado'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Notifications'),
      ),
      findsOneWidget,
    );
    expect(find.byType(CustomInformation), findsWidgets);
    expect(find.text('Sofiya Reyes'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Profile')),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Menu')),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Mercado Connect'),
      ),
      findsOneWidget,
    );
  });
}
