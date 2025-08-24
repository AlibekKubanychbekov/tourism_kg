import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/presentation/bloc/order_bloc.dart';

class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({super.key});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  final _tourDateIdController = TextEditingController();
  final _quantityController = TextEditingController();

  @override
  void dispose() {
    _tourDateIdController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<OrderBloc>()..add(OrdersFetched()),
      child: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state.createStatus == CreateOrderStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Заказ успешно создан!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).pop(); // Возвращаемся на предыдущий экран
          }
          if (state.createStatus == CreateOrderStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Ошибка создания заказа'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Center(
          child: AuthCardContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Новый заказ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 24),
                BaseTextField(
                  controller: _tourDateIdController,
                  keyboardType: TextInputType.number,
                  hintText: 'ID тура',
                ),
                const SizedBox(height: 16),
                BaseTextField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  hintText: 'Количество человек',
                ),
                const SizedBox(height: 24),
                BlocBuilder<OrderBloc, OrderState>(
                  builder: (context, state) {
                    final isCreating =
                        state.createStatus == CreateOrderStatus.creating;
                    return BaseElevatedButton(
                      onPressed: isCreating
                          ? null
                          : () {
                              final tourDateId = int.tryParse(
                                _tourDateIdController.text,
                              );
                              final quantity = int.tryParse(
                                _quantityController.text,
                              );
                              if (tourDateId != null && quantity != null) {
                                context.read<OrderBloc>().add(
                                  OrderCreated(
                                    CreateOrderParams(
                                      tourDateId: tourDateId,
                                      quantity: quantity,
                                    ),
                                  ),
                                );
                              }
                            },
                      isLoading: isCreating,
                      text: 'Создать',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
