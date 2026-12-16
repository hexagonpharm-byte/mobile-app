import 'package:flutter/material.dart';

import 'config/api_config.dart';
import 'config/locale_controller.dart';
import 'data/repositories/catalog_repository.dart';
import 'data/services/api_client.dart';
import 'l10n/app_localizations.dart';
import 'ui/core/app_theme.dart';
import 'ui/shell/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeController = await LocaleController.load();
  final repository = CatalogRepository(
    ApiClient(baseUrl: ApiConfig.baseUrl, apiKey: ApiConfig.publicKey),
  );
  runApp(HexagonApp(
    localeController: localeController,
    repository: repository,
  ));
}

class HexagonApp extends StatelessWidget {
  const HexagonApp({
    super.key,
    required this.localeController,
    required this.repository,
  });

  final LocaleController localeController;
  final CatalogRepository repository;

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
        home: AppShell(
          localeController: localeController,
          repository: repository,
        ),
      ),
    );
  }
}
