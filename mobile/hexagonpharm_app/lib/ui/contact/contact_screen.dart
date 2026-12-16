import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../core/placeholder_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: AppLocalizations.of(context).tabContact,
      icon: Icons.call_outlined,
    );
  }
}
