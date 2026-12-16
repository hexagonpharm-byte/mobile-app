import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../core/placeholder_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: AppLocalizations.of(context).tabProducts,
      icon: Icons.grid_view_outlined,
    );
  }
}
