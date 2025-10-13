import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/domain/usecase/get_my_orders_usecase.dart';
import 'package:eshop/domain/models/my_orders.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  final GetMyOrdersUseCase getMyOrdersUseCase;

  MyOrdersCubit(this.getMyOrdersUseCase) : super(MyOrdersInitial());

  Future<void> getMyOrders() async {
    emit(MyOrdersLoading());

    final result = await getMyOrdersUseCase(const NoParams());

    result.fold(
      (failure) => emit(MyOrdersError(failure.message)),
      (orders) => emit(MyOrdersLoaded(orders)),
    );
  }

  void resetState() {
    emit(MyOrdersInitial());
  }
}
