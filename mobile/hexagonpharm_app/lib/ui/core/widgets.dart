import 'package:flutter/material.dart';

import '../../data/models/catalog.dart';
import '../../data/services/api_client.dart';
import '../../l10n/app_localizations.dart';
import 'app_colors.dart';
import 'catalog_view_model.dart';

String formatPrice(AppLocalizations text, num price) => text.priceEgp(
    price == price.roundToDouble()
        ? price.toInt().toString()
        : price.toStringAsFixed(2));

String languageOf(BuildContext context) =>
    Localizations.localeOf(context).languageCode;

/// Shows loading, error or empty messages; otherwise [builder].
class CatalogGate extends StatelessWidget {
  const CatalogGate({super.key, required this.model, required this.builder});

  final CatalogViewModel model;
  final Widget Function(BuildContext, Catalog) builder;

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final catalog = model.catalog;
    if (model.loading) return const Center(child: CircularProgressIndicator());
    if (model.error != null || catalog == null) {
      return Message(
        model.error == ApiError.offline ? text.noInternet : text.loadFailed,
        action: text.retry,
        onAction: model.load,
      );
    }
    if (catalog.products.isEmpty) {
      return Message(text.noProducts, action: text.retry, onAction: model.load);
    }
    return builder(context, catalog);
  }
}

class Message extends StatelessWidget {
  const Message(this.message, {super.key, this.action, this.onAction});

  final String message;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(message, textAlign: TextAlign.center),
            if (action != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onAction, child: Text(action!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// A product photo with a neutral hexagon when it is missing or fails.
class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key, required this.label});

  final String? url;
  final String label;

  @override
  Widget build(BuildContext context) {
    const placeholder = Center(
      child: Icon(Icons.hexagon_outlined, size: 48, color: AppColors.borderSubtle),
    );
    final source = url;
    if (source == null || source.isEmpty) return placeholder;
    return Image.network(
      source,
      fit: BoxFit.contain,
      semanticLabel: label,
      errorBuilder: (_, __, ___) => placeholder,
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final language = languageOf(context);
    final name = product.name.of(language);
    final pack = product.pack.of(language);
    final price = product.lowestPrice;
    final priceText = product.comingSoon || price == null
        ? text.comingSoon
        : product.sizes.length > 1
            ? text.fromPrice(formatPrice(text, price))
            : formatPrice(text, price);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 88,
                height: 88,
                child: ProductImage(product.imageUrl, label: name),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      pack.isEmpty ? product.form.of(language) : pack,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 6),
                    Text(priceText,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
