import 'dart:async';

import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

 
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  late PageController _pageController;
  Timer? _timer;
  static const int _totalPages = 3;

  PageController get pageController => _pageController;
  int get totalPages => _totalPages;

  void initializeCarousel() {
    _pageController = PageController(viewportFraction: 0.9);
    _startAutoScroll();
    emit(HomeCarouselInitialized(currentPage: 0));
  }

  void disposeCarousel() {
    _timer?.cancel();
    _pageController.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (state is HomeCarouselInitialized) {
        final currentState = state as HomeCarouselInitialized;
        int nextPage;

        if (currentState.currentPage < _totalPages - 1) {
          nextPage = currentState.currentPage + 1;
        } else {
          nextPage = 0;
        }

        if (_pageController.hasClients) {
          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  void onPageChanged(int page) {
    emit(HomeCarouselInitialized(currentPage: page));
  }

  void pauseAutoScroll() {
    _timer?.cancel();
  }

  void resumeAutoScroll() {
    _startAutoScroll();
  }

  List<Map<String, dynamic>> getBannerData() {
    return [
      {
        'title': 'Big Sale',
        'subtitle': 'Up to 50%',
        'colors': [Colors.orange.shade400, Colors.orange.shade600],
        'icon': Icons.shopping_bag_outlined,
      },
      {
        'title': 'Flash Deal',
        'subtitle': 'Up to 70%',
        'colors': [Colors.purple.shade400, Colors.purple.shade600],
        'icon': Icons.flash_on,
      },
      {
        'title': 'New Arrivals',
        'subtitle': 'Fresh Collection',
        'colors': [Colors.blue.shade400, Colors.blue.shade600],
        'icon': Icons.new_releases,
      },
    ];
  }
}
