import 'package:flutter/material.dart';

import '../../repo/repo.dart';
import '../controllers/order_controller/order_controller.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late final OrderController controller;

  @override
  void initState() {
    super.initState();
    controller = OrderController(
      repo: OrderRepo(),
    );

    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = controller.state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои заказы'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (state.isProcessing)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              )
            else
              Expanded(
                  child: ListView.builder(
                      itemCount: state.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        final order = state.data?[index];
                        return ListTile(
                          title: Text('Заказ №${order?.id}'),
                          subtitle: Text(order?.status ?? ''),
                        );
                      })),
            ElevatedButton(
              onPressed: state.isProcessing
                  ? null
                  : () {
                      controller.submitOrder(
                        userId: 1,
                        serviceId: 2,
                      );
                    },
              child: const Text('Создать заказ'),
            ),
          ],
        ),
      ),
    );
  }
}
