import 'package:flutter/material.dart';
import 'package:tourism_kg/app/app.dart';
import 'package:tourism_kg/bootstrap.dart';
import 'package:tourism_kg/core/service/service_locator.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.setup();

  await bootstrap(() => const KyrgyzTourism());
}
