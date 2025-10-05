import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  CarouselSliderController? _carouselController;
  Timer? _timer;
  static const int _realPages = 3;

  CarouselSliderController? get carouselController => _carouselController;
  int get realPages => _realPages;

  void initializeCarousel() {
    _carouselController = CarouselSliderController();
    _startAutoScroll();
    emit(HomeCarouselInitialized(currentPage: 0));
  }

  void disposeCarousel() {
    _timer?.cancel();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_carouselController != null) {
        _carouselController!.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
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
