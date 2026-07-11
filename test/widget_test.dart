import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chintan_portfolio/main.dart';

void main() {
  testWidgets('Portfolio app loads hero content', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ChintanPortfolioApp());
    // Avoid pumpAndSettle — contact section has a repeating pulse animation.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Chintan'), findsWidgets);
    expect(find.textContaining('Flutter Developer'), findsWidgets);
  });
}
