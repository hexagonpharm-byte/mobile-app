import 'package:flutter/material.dart';

import '../../data/models/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../core/app_colors.dart';
import '../core/widgets.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.family,
  });

  final Product product;
  final Family? family;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _size = 0;

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context);
    final language = languageOf(context);
    final titles = Theme.of(context).textTheme;
    final product = widget.product;
    final dark = product.familyId == 'jaguar';
    final size = product.sizes.isEmpty ? null : product.sizes[_size];
    final name = product.name.of(language);
    final otherName = product.name.of(language == 'ar' ? 'en' : 'ar');
    final form = product.form.of(language);
    final pack = product.pack.of(language);
    final note = product.compositionNote.of(language);
    final dose = product.dose.of(language);
    final warnings = product.warnings(language);
    final uses = product.uses(language);
    final composition = product.composition(language);

    Widget section(String title, List<Widget> children) => Card(
          color: AppColors.white,
          margin: const EdgeInsets.only(top: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: titles.titleMedium),
                const SizedBox(height: 8),
                ...children,
              ],
            ),
          ),
        );

    Widget line(String value) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(value),
        );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark ? AppColors.charcoal : null,
        foregroundColor: dark ? AppColors.warmWhite : null,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              height: 260,
              color: dark ? AppColors.charcoal : AppColors.white,
              child: ProductImage(size?.imageUrl ?? product.imageUrl,
                  label: name),
            ),
            const SizedBox(height: 16),
            Text(widget.family?.name.of(language) ?? '',
                style: const TextStyle(color: AppColors.textSecondary)),
            Text(name, style: titles.headlineSmall),
            Text(otherName,
                style: const TextStyle(color: AppColors.textSecondary)),
            Text([form, pack].where((s) => s.isNotEmpty).join(' · ')),
            const SizedBox(height: 12),
            if (product.comingSoon || size == null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Chip(label: Text(text.comingSoon)),
              )
            else ...[
              Text('${text.price} · ${size.label.of(language)}'),
              Text(formatPrice(text, size.price), style: titles.headlineMedium),
              if (product.sizes.length > 1)
                Wrap(
                  spacing: 8,
                  children: [
                    for (var i = 0; i < product.sizes.length; i++)
                      ChoiceChip(
                        label: Text(product.sizes[i].label.of(language)),
                        selected: i == _size,
                        onSelected: (_) => setState(() => _size = i),
                      ),
                  ],
                ),
            ],
            section(text.composition, [
              if (composition.isEmpty) line(text.seeLeaflet),
              for (final item in composition)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(item.role == null
                            ? item.name
                            : '${item.name} (${item.role})'),
                      ),
                      if (item.amount != null) ...[
                        const SizedBox(width: 12),
                        Text(item.amount!),
                      ],
                    ],
                  ),
                ),
              if (note.isNotEmpty) line(note),
            ]),
            section(text.uses, [
              if (uses.isEmpty) line(text.seeLeaflet),
              for (final use in uses) line('• $use'),
            ]),
            section(text.dosage, [line(dose.isEmpty ? text.seeLeaflet : dose)]),
            section(text.beforeUse, [
              if (warnings.isEmpty) line(text.seeLeaflet),
              for (final warning in warnings) line('• $warning'),
              const SizedBox(height: 8),
              Text(text.supplementNote,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ]),
          ],
        ),
      ),
    );
  }
}
