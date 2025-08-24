import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/features/tour/presentation/bloc/tour_bloc.dart';
import 'package:tourism_kg/features/tour/presentation/screens/create_tour_page.dart';

class TourListPage extends StatelessWidget {
  const TourListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<TourBloc>()..add(ToursFetched()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Туры')),
        body: BlocBuilder<TourBloc, TourState>(
          builder: (context, state) {
            if (state.status == TourStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView.builder(
              itemCount: state.tours.length,
              itemBuilder: (context, index) {
                final tour = state.tours[index];
                return ListTile(
                  leading: tour.image != null
                      ? Image.network(tour.image!)
                      : null,
                  title: Text(tour.title),
                  subtitle: Text('${tour.price} сом'),
                );
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const CreateTourPage()),
          ),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
