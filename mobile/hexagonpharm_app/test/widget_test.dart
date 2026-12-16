import 'package:app/config/locale_controller.dart';
import 'package:app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_catalog.dart';

Future<void> pumpApp(WidgetTester tester, {bool offline = false}) async {
  final controller = await LocaleController.load();
  await tester.pumpWidget(HexagonApp(
    localeController: controller,
    repository: fakeRepository(offline: offline),
  ));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('every tab opens its screen', (tester) async {
    await pumpApp(tester);
    final tabs = {
      Icons.grid_view_outlined: 'Products',
      Icons.shopping_cart_outlined: 'Cart',
      Icons.call_outlined: 'Contact',
      Icons.home_outlined: 'Home',
    };
    for (final tab in tabs.entries) {
      await tester.tap(find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(tab.key),
      ));
      await tester.pumpAndSettle();
      final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(
        (bar.destinations[bar.selectedIndex] as NavigationDestination).label,
        tab.value,
      );
    }
  });

  testWidgets('a product opens with its sizes and leaflet note', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Test Spray'));
    await tester.pumpAndSettle();

    expect(find.text('EGP 20'), findsOneWidget);
    await tester.tap(find.text('100 ml'));
    await tester.pumpAndSettle();
    expect(find.text('EGP 30'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Dosage'), 200);
    expect(find.text('See the leaflet inside the pack.'), findsWidgets);
  });

  testWidgets('offline shows a friendly message with retry', (tester) async {
    await pumpApp(tester, offline: true);
    expect(find.text('No internet connection.'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('language switches to Arabic, right to left, and is remembered',
      (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(find.text('الرئيسية'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.rtl,
    );

    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester);
    expect(find.text('الرئيسية'), findsOneWidget);
  });
}
