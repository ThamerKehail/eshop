import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> {
  Timer? _timer;

  TimerCubit() : super(const TimerInitial());

  void startTimer(Duration duration) {
    _timer?.cancel();

    emit(TimerRunning(duration));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final currentState = state;
      if (currentState is TimerRunning) {
        final newDuration = Duration(
          seconds: currentState.remainingTime.inSeconds - 1,
        );

        if (newDuration.inSeconds <= 0) {
          timer.cancel();
          emit(const TimerFinished());
        } else {
          emit(TimerRunning(newDuration));
        }
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    if (state is TimerRunning) {
      emit(TimerPaused((state as TimerRunning).remainingTime));
    }
  }

  void resumeTimer() {
    if (state is TimerPaused) {
      startTimer((state as TimerPaused).remainingTime);
    }
  }

  void resetTimer(Duration duration) {
    _timer?.cancel();
    emit(TimerRunning(duration));
    startTimer(duration);
  }

  void stopTimer() {
    _timer?.cancel();
    emit(const TimerInitial());
  }

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
