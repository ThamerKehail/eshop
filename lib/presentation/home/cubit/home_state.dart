part of 'home_cubit.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeCarouselInitialized extends HomeState {
  final int currentPage;

  HomeCarouselInitialized({required this.currentPage});
}
