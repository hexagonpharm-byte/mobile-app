import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../core/placeholder_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: AppLocalizations.of(context).tabCart,
      icon: Icons.shopping_cart_outlined,
    );
  }
}
