part of 'timer_cubit.dart';

abstract class TimerState {
  const TimerState();
}

class TimerInitial extends TimerState {
  const TimerInitial();
}

class TimerRunning extends TimerState {
  final Duration remainingTime;

  const TimerRunning(this.remainingTime);
}

class TimerPaused extends TimerState {
  final Duration remainingTime;

  const TimerPaused(this.remainingTime);
}

class TimerFinished extends TimerState {
  const TimerFinished();
}
