import 'package:flutter/material.dart';

import '../../data/models/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../core/catalog_view_model.dart';
import '../core/widgets.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({
    super.key,
    required this.model,
    required this.onProduct,
    this.focusSearch = false,
  });

  final CatalogViewModel model;
  final ValueChanged<Product> onProduct;
  final bool focusSearch;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final _search = TextEditingController(text: widget.model.query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clear() {
    _search.clear();
    widget.model.search('');
  }

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final language = languageOf(context);
    final model = widget.model;

    return CatalogGate(
      model: model,
      builder: (context, catalog) {
        final products = model.visibleProducts;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: TextField(
                controller: _search,
                autofocus: widget.focusSearch,
                onChanged: model.search,
                decoration: InputDecoration(
                  hintText: text.search,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: model.query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: text.clearSearch,
                          onPressed: _clear,
                          icon: const Icon(Icons.close),
                        ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  for (final entry in <(String?, String)>[
                    (null, text.all),
                    for (final f in catalog.families)
                      (f.id, f.name.of(language)),
                  ])
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text(entry.$2),
                        selected: model.familyId == entry.$1,
                        onSelected: (_) => model.filter(entry.$1),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: products.isEmpty
                  ? Message(
                      text.noMatch(model.query),
                      action: text.clearSearch,
                      onAction: () {
                        _clear();
                        model.filter(null);
                      },
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      itemCount: products.length,
                      itemBuilder: (context, i) => ProductCard(
                        product: products[i],
                        onTap: () => widget.onProduct(products[i]),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
