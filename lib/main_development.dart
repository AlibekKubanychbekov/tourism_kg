import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:tourism_kg/app/view/app.dart';
import 'package:tourism_kg/bootstrap.dart';
import 'package:tourism_kg/core/provider/theme_provider.dart';
import 'package:tourism_kg/core/service/service_locator.dart' as di;
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.setup();

  await bootstrap(
    () => MultiProvider(
      providers: [
        BlocProvider(create: (context) => di.di<AuthBloc>()),
        ChangeNotifierProvider(
          create: (context) => ThemeProvider(sharedPref: di.di()),
        ),
      ],
      child: const KyrgyzTourism(),
    ),
  );
}
