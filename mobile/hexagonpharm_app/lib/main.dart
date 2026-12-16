import 'package:flutter/material.dart';

import 'config/locale_controller.dart';
import 'l10n/app_localizations.dart';
import 'ui/core/app_theme.dart';
import 'ui/shell/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeController = await LocaleController.load();
  runApp(HexagonApp(localeController: localeController));
}

class HexagonApp extends StatelessWidget {
  const HexagonApp({super.key, required this.localeController});

  final LocaleController localeController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: localeController,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        theme: buildAppTheme(),
        locale: localeController.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        // English first, so phones in any other language get English.
        supportedLocales: const [Locale('en'), Locale('ar')],
        home: AppShell(localeController: localeController),
      ),
    );
  }
}
