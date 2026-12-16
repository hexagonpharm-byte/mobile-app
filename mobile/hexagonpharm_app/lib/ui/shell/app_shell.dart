import 'package:flutter/material.dart';

import '../../config/locale_controller.dart';
import '../../l10n/app_localizations.dart';
import '../cart/cart_screen.dart';
import '../contact/contact_screen.dart';
import '../home/home_screen.dart';
import '../products/products_screen.dart';

/// Top bar, the four tabs, and the Android back behaviour.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.localeController});

  final LocaleController localeController;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    ProductsScreen(),
    CartScreen(),
    ContactScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) setState(() => _index = 0);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Image.asset(
            'assets/logo/hexagonpharm-symbol.png',
            height: 36,
            semanticLabel: text.appTitle,
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  widget.localeController.setLanguage(isArabic ? 'en' : 'ar'),
              child: Text(text.switchLanguage),
            ),
          ],
        ),
        body: SafeArea(child: _screens[_index]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              label: text.tabHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.grid_view_outlined),
              label: text.tabProducts,
            ),
            NavigationDestination(
              icon: const Icon(Icons.shopping_cart_outlined),
              label: text.tabCart,
            ),
            NavigationDestination(
              icon: const Icon(Icons.call_outlined),
              label: text.tabContact,
            ),
          ],
        ),
      ),
    );
  }
}
