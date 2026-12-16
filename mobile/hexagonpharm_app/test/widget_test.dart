import 'package:app/config/locale_controller.dart';
import 'package:app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpApp(WidgetTester tester) async {
  final controller = await LocaleController.load();
  await tester.pumpWidget(HexagonApp(localeController: controller));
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
      // Once in the tab bar and once as the screen title.
      expect(find.text(tab.value), findsNWidgets(2));
    }
  });

  testWidgets('language switches to Arabic, right to left, and is remembered',
      (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(find.text('الرئيسية'), findsNWidgets(2));
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.rtl,
    );

    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester);
    expect(find.text('الرئيسية'), findsNWidgets(2));
  });
}
