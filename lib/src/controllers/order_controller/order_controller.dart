import 'package:flutter/foundation.dart';

import '../../../repo/repo.dart';
import '../../models/order.dart';
import '../base_controller.dart';
part 'order_state.dart';

class OrderController extends Controller<OrderState> {
  final Repo repo;
  OrderController({required this.repo})
      : super(const OrderState.idle(data: null));

  void submitOrder({
    required int userId,
    required int serviceId,
  }) async {
    if (state.isProcessing) return;
    setState(OrderState.processing(data: state.data));
    try {
      final result =
          await repo.createOrder(userId: userId, serviceId: serviceId);
      setState(OrderState.successful(data: [...?state.data, result]));
    } catch (error, stackTrace) {
      onError(error, stackTrace);
      setState(OrderState.error(data: state.data, message: error.toString()));
    }
  }

  @override
  String get name => "OrderController";

  @override
  void onError(Object error, StackTrace stackTrace) {
    debugPrint("|$name| Error: $error\n$stackTrace");
  }
}
