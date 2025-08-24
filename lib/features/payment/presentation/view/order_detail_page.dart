import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/order_detail_status.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/features/payment/presentation/bloc/order_detail_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({required this.orderId, super.key});
  final int orderId;

  @override
  Widget build(BuildContext context) {
    Future<void> _launchURL(String urlString) async {
      if (!await launchUrl(Uri.parse(urlString))) {
        throw Exception('Could not launch $urlString');
      }
    }

    return BlocProvider(
      create: (context) =>
          di<OrderDetailBloc>()..add(OrderDetailFetched(orderId)),
      child: Scaffold(
        appBar: AppBar(title: Text('Заказ №$orderId')),
        body: BlocConsumer<OrderDetailBloc, OrderDetailState>(
          listener: (context, state) {
            if (state.status == OrderDetailStatus.deleted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Заказ удален')));
              Navigator.of(context).pop();
            }
            if (state.paymentUrl != null) {
              _launchURL(state.paymentUrl!);
            }
            if (state.status == OrderDetailStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message ?? 'Ошибка')),
              );
            }
          },
          builder: (context, state) {
            if (state.status == OrderDetailStatus.loading ||
                state.status == OrderDetailStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.status == OrderDetailStatus.success &&
                state.order != null) {
              final order = state.order!;
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Цена: ${order.totalPrice} сом',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text('Количество: ${order.quantity}'),
                    Text(
                      'Статус оплаты: ${order.isPaid ? "Оплачен" : "Не оплачен"}',
                    ),
                    const Spacer(),
                    if (!order.isPaid)
                      BaseElevatedButton(
                        isLoading:
                            state.status == OrderDetailStatus.paymentInProgress,
                        onPressed: () {
                          context.read<OrderDetailBloc>().add(
                            PaymentInitiated(order.id),
                          );
                        },
                        text: 'Оплатить',
                      ),
                    24.verticalSpace,
                    BaseElevatedButton(
                      onPressed: state.status == OrderDetailStatus.loading
                          ? null
                          : () {
                              context.read<OrderDetailBloc>().add(
                                OrderDeleted(order.id),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text('Удалить заказ'),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text('Не удалось загрузить заказ.'));
          },
        ),
      ),
    );
  }
}
