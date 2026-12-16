import 'package:flutter/material.dart';

import '../../config/locale_controller.dart';
import '../../data/models/catalog.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../l10n/app_localizations.dart';
import '../cart/cart_screen.dart';
import '../contact/contact_screen.dart';
import '../core/catalog_view_model.dart';
import '../detail/product_detail_screen.dart';
import '../home/home_screen.dart';
import '../products/products_screen.dart';

/// Top bar, the four tabs, and the Android back behaviour.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.localeController,
    required this.repository,
  });

  final LocaleController localeController;
  final CatalogRepository repository;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  bool _focusSearch = false;
  late final _catalog = CatalogViewModel(widget.repository);

  @override
  void initState() {
    super.initState();
    _catalog.load();
  }

  @override
  void dispose() {
    _catalog.dispose();
    super.dispose();
  }

  void _openTab(int index, {bool focusSearch = false}) => setState(() {
        _index = index;
        _focusSearch = focusSearch;
      });

  void _openProduct(Product product) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => ProductDetailScreen(
        product: product,
        family: _catalog.catalog?.family(product.familyId),
      ),
    ));
  }

  Widget _screen() {
    switch (_index) {
      case 1:
        return ProductsScreen(
          model: _catalog,
          onProduct: _openProduct,
          focusSearch: _focusSearch,
        );
      case 2:
        return const CartScreen();
      case 3:
        return const ContactScreen();
      default:
        return HomeScreen(
          model: _catalog,
          onSearch: () {
            _catalog.filter(null);
            _openTab(1, focusSearch: true);
          },
          onFamily: (id) {
            _catalog.search('');
            _catalog.filter(id);
            _openTab(1);
          },
          onProduct: _openProduct,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _openTab(0);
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
        body: SafeArea(
          child: ListenableBuilder(
            listenable: _catalog,
            builder: (context, _) => _screen(),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _openTab,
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
