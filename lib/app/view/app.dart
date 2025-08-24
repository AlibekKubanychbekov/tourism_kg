import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/provider/theme_provider.dart';
import 'package:tourism_kg/core/router/router.dart';
import 'package:tourism_kg/l10n/arb/app_localizations.dart';

class KyrgyzTourism extends StatelessWidget {
  const KyrgyzTourism({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp.router(
      routerConfig: router,
      theme: ThemeData(fontFamily: 'Montserrat', useMaterial3: true),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Montserrat',
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
