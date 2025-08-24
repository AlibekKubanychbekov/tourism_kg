import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';
import 'package:tourism_kg/features/tour/presentation/bloc/tour_bloc.dart';
import 'package:tourism_kg/features/tour/presentation/screens/tour_list_page.dart';

class CreateTourPage extends StatefulWidget {
  const CreateTourPage({super.key});
  @override
  State<CreateTourPage> createState() => _CreateTourPageState();
}

class _CreateTourPageState extends State<CreateTourPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _placeController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _placeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<TourBloc>()..add(ToursFetched()),
      child: BlocListener<TourBloc, TourState>(
        listener: (context, state) {
          if (state.createStatus == CreateTourStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Тур успешно создан!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const TourListPage()),
            );
          }
          if (state.createStatus == CreateTourStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Ошибка создания тура'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Center(
          child: SingleChildScrollView(
            child: AuthCardContainer(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Новый тур',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28),
                  ),
                  const SizedBox(height: 24),
                  BaseTextField(
                    controller: _titleController,
                    hintText: 'Название тура',
                  ),
                  const SizedBox(height: 16),
                  BaseTextField(
                    controller: _descriptionController,
                    hintText: 'Описание',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  BaseTextField(
                    controller: _priceController,
                    hintText: 'Цена (в сомах)',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  BaseTextField(
                    controller: _placeController,
                    hintText: 'Место',
                  ),
                  const SizedBox(height: 24),
                  BlocBuilder<TourBloc, TourState>(
                    builder: (context, state) {
                      final isCreating =
                          state.createStatus == CreateTourStatus.creating;
                      return BaseElevatedButton(
                        isLoading: isCreating,
                        onPressed: () {
                          final params = CreateTourParams(
                            title: _titleController.text,
                            description: _descriptionController.text,
                            price: int.tryParse(_priceController.text) ?? 0,
                            place: _placeController.text,
                          );
                          context.read<TourBloc>().add(TourCreated(params));
                        },
                        text: 'Создать',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
