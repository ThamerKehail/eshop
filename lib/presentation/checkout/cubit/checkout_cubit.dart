import 'package:bloc/bloc.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/domain/models/order.dart';
import 'package:eshop/domain/usecase/create_order_usecase.dart';
import 'package:meta/meta.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final CreateOrderUseCase _createOrderUseCase;

  CheckoutCubit(this._createOrderUseCase) : super(CheckoutInitial());

  Future<void> createOrder(OrderRequest orderRequest) async {
    emit(CheckoutLoading());

    final result = await _createOrderUseCase(orderRequest);

    result.fold(
      (failure) => emit(CheckoutError(failure.message)),
      (order) => emit(CheckoutSuccess(order)),
    );
  }
}
