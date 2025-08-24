import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/features/order/presentation/bloc/order_bloc.dart';
import 'package:tourism_kg/features/payment/presentation/view/order_detail_page.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<OrderBloc>()..add(OrdersFetched()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Мои заказы')),
        body: BlocBuilder<OrderBloc, OrderState>(
          builder: (context, state) {
            if (state.status == OrderStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            return RefreshIndicator(
              onRefresh: () async {
                context.read<OrderBloc>().add(OrdersFetched());
              },
              child: ListView.builder(
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  final order = state.orders[index];
                  return ListTile(
                    title: Text(
                      'Заказ №${order.id} от ${order.createdAt.toLocal()}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => OrderDetailPage(orderId: order.id),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
