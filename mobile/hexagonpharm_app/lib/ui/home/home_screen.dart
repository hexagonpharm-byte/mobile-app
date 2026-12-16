import 'package:flutter/material.dart';

import '../../data/models/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../core/app_colors.dart';
import '../core/catalog_view_model.dart';
import '../core/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.model,
    required this.onSearch,
    required this.onFamily,
    required this.onProduct,
  });

  final CatalogViewModel model;
  final VoidCallback onSearch;
  final ValueChanged<String> onFamily;
  final ValueChanged<Product> onProduct;

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final language = languageOf(context);
    final titles = Theme.of(context).textTheme;

    return CatalogGate(
      model: model,
      builder: (context, catalog) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.charcoal,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text.heroTitle,
                    style: titles.headlineSmall
                        ?.copyWith(color: AppColors.warmWhite)),
                const SizedBox(height: 8),
                Text(text.heroText,
                    style: const TextStyle(color: AppColors.warmWhite)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onSearch,
            icon: const Icon(Icons.search),
            label: Text(text.search),
          ),
          const SizedBox(height: 24),
          Text(text.families, style: titles.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final family in catalog.families)
                ActionChip(
                  label: Text(
                    '${family.name.of(language)} · ${text.productCount(catalog.products.where((p) => p.familyId == family.id).length)}',
                  ),
                  onPressed: () => onFamily(family.id),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(text.featured, style: titles.titleLarge),
          const SizedBox(height: 8),
          for (final product in catalog.products.where((p) => p.featured))
            ProductCard(product: product, onTap: () => onProduct(product)),
        ],
      ),
    );
  }
}
