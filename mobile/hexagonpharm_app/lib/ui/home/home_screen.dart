import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../core/placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: AppLocalizations.of(context).tabHome,
      icon: Icons.home_outlined,
    );
  }
}
