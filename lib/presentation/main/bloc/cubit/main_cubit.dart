import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(const MainLoaded(0));

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updateIndex(int index) {
    if (index != _currentIndex && index >= 0 && index < 4) {
      _currentIndex = index;
      emit(MainLoaded(index));
    }
  }

  void resetToHome() {
    _currentIndex = 0;
    emit(const MainLoaded(0));
  }
}
