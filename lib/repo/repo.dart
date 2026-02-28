import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../core/utils/api_exception.dart';
import '../src/models/order.dart';

abstract class Repo {
  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  });
}

class OrderRepo implements Repo {
  @override
  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    try {
      // imitating server response
      // await Future.delayed(const Duration(seconds: 2));
      // return Order(id: 1, status: "In progress", paymentUrl: "https://example.com/payments/1");
      final response = await http.post(
        Uri.parse('https://example.com/api/orders'),
        body: jsonEncode({
          'userId': userId,
          'serviceId': serviceId,
        }),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Order.fromJson(data);
      } else {
        final data = jsonDecode(response.body);
        throw ApiException(
          data['message'] ?? 'Unknown error',
          statusCode: response.statusCode,
        );
      }
    } on SocketException {
      throw ApiException('No internet connection');
    } on TimeoutException {
      throw ApiException('Request timeout');
    } catch (e) {
      throw ApiException('Unexpected error');
    }
  }
}
