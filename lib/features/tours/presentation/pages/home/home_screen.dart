import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_event.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/bloc/main_bloc.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/widgets/main_body_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<MainBloc>()..add(GetData(NoParams())),

      child: const MainView(),
    );
  }
}
