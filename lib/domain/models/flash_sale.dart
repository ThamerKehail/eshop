import 'package:eshop/domain/models/product.dart';

class FlashSale {
  final DateTime endTime;
  final List<Product> products;

  const FlashSale({required this.endTime, required this.products});

  FlashSale copyWith({DateTime? endTime, List<Product>? products}) {
    return FlashSale(
      endTime: endTime ?? this.endTime,
      products: products ?? this.products,
    );
  }

  Duration get remainingTime {
    final now = DateTime.now();
    if (endTime.isAfter(now)) {
      return endTime.difference(now);
    }
    return Duration.zero;
  }

  bool get isActive => remainingTime > Duration.zero;

  @override
  String toString() {
    return 'FlashSale{endTime: $endTime, products: ${products.length}}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FlashSale &&
        other.endTime == endTime &&
        other.products.length == products.length;
  }

  @override
  int get hashCode => endTime.hashCode ^ products.hashCode;
}
