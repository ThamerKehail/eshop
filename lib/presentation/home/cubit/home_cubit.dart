import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  CarouselSliderController? _carouselController;
  static const int _realPages = 3;

  CarouselSliderController? get carouselController => _carouselController;
  int get realPages => _realPages;

  void initializeCarousel() {
    _carouselController = CarouselSliderController();
    emit(HomeCarouselInitialized(currentPage: 0));
  }

  void disposeCarousel() {
    _carouselController = null;
  }

  @override
  Future<void> close() {
    return super.close();
  }

  void onPageChanged(int page) {
    emit(HomeCarouselInitialized(currentPage: page));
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
