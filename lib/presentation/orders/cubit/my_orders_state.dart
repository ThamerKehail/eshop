part of 'my_orders_cubit.dart';

abstract class MyOrdersState {}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class MyOrdersLoaded extends MyOrdersState {
  final MyOrdersDomain orders;

  MyOrdersLoaded(this.orders);
}

class MyOrdersError extends MyOrdersState {
  final String message;

  MyOrdersError(this.message);
}
