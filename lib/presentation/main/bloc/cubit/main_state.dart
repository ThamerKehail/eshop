part of 'main_cubit.dart';

@immutable
sealed class MainState {
  const MainState();
}

final class MainInitial extends MainState {
  const MainInitial();
}

final class MainLoading extends MainState {
  const MainLoading();
}

final class MainLoaded extends MainState {
  final int currentIndex;
  const MainLoaded(this.currentIndex);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MainLoaded && other.currentIndex == currentIndex;
  }

  @override
  int get hashCode => currentIndex.hashCode;
}

final class MainError extends MainState {
  final String message;
  const MainError(this.message);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MainError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
