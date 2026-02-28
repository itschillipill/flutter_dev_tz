part of 'order_controller.dart';

sealed class OrderState extends _$OrderStateBase {
  /// Idling state
  /// {@macro OrderState}
  const factory OrderState.idle({
    required List<Order>? data,
    String message,
  }) = OrderState$Idle;

  /// Processing
  /// {@macro OrderState}
  const factory OrderState.processing({
    required List<Order>? data,
    String message,
  }) = OrderState$Processing;

  /// Successful
  /// {@macro OrderState}
  const factory OrderState.successful({
    required List<Order>? data,
    String message,
  }) = OrderState$Successful;

  /// An error has occurred
  /// {@macro OrderState}
  const factory OrderState.error({
    required List<Order>? data,
    String message,
  }) = OrderState$Error;

  /// {@macro OrderState}
  const OrderState({required super.data, required super.message});
}

/// Idling state
final class OrderState$Idle extends OrderState {
  const OrderState$Idle({required super.data, super.message = 'Idling'});
}

/// Processing
final class OrderState$Processing extends OrderState {
  const OrderState$Processing(
      {required super.data, super.message = 'Processing'});
}

/// Successful
final class OrderState$Successful extends OrderState {
  const OrderState$Successful(
      {required super.data, super.message = 'Successful'});
}

/// Error
final class OrderState$Error extends OrderState {
  const OrderState$Error(
      {required super.data, super.message = 'An error has occurred.'});
}

/// Pattern matching for [OrderState].
typedef OrderStateMatch<R, S extends OrderState> = R Function(S state);

@immutable
abstract base class _$OrderStateBase {
  const _$OrderStateBase({required this.data, required this.message});

  /// Data entity payload.
  @nonVirtual
  final List<Order>? data;

  /// Message or state description.
  @nonVirtual
  final String message;

  /// Has data?
  bool get hasData => data != null;

  /// If an error has occurred?
  bool get hasError => maybeMap<bool>(orElse: () => false, error: (_) => true);

  /// Is in progress state?
  bool get isProcessing =>
      maybeMap<bool>(orElse: () => false, processing: (_) => true);

  /// Is in idle state?
  bool get isIdling => !isProcessing;

  /// Pattern matching for [OrderState].
  R map<R>({
    required OrderStateMatch<R, OrderState$Idle> idle,
    required OrderStateMatch<R, OrderState$Processing> processing,
    required OrderStateMatch<R, OrderState$Successful> successful,
    required OrderStateMatch<R, OrderState$Error> error,
  }) =>
      switch (this) {
        OrderState$Idle s => idle(s),
        OrderState$Processing s => processing(s),
        OrderState$Successful s => successful(s),
        OrderState$Error s => error(s),
        _ => throw AssertionError(),
      };

  /// Pattern matching for [OrderState].
  R maybeMap<R>({
    OrderStateMatch<R, OrderState$Idle>? idle,
    OrderStateMatch<R, OrderState$Processing>? processing,
    OrderStateMatch<R, OrderState$Successful>? successful,
    OrderStateMatch<R, OrderState$Error>? error,
    required R Function() orElse,
  }) =>
      map<R>(
        idle: idle ?? (_) => orElse(),
        processing: processing ?? (_) => orElse(),
        successful: successful ?? (_) => orElse(),
        error: error ?? (_) => orElse(),
      );

  /// Pattern matching for [OrderState].
  R? mapOrNull<R>({
    OrderStateMatch<R, OrderState$Idle>? idle,
    OrderStateMatch<R, OrderState$Processing>? processing,
    OrderStateMatch<R, OrderState$Successful>? successful,
    OrderStateMatch<R, OrderState$Error>? error,
  }) =>
      map<R?>(
        idle: idle ?? (_) => null,
        processing: processing ?? (_) => null,
        successful: successful ?? (_) => null,
        error: error ?? (_) => null,
      );

  @override
  int get hashCode => data.hashCode;

  @override
  bool operator ==(Object other) => identical(this, other);

  @override
  String toString() => 'OrderState{message: $message}';
}
