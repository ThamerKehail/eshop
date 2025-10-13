import 'package:eshop/data/response/flash_sale_response.dart';
import 'package:eshop/data/mapper/product_mapper.dart';
import 'package:eshop/domain/models/flash_sale.dart';

class FlashSaleMapper {
  static FlashSale toDomain(FlashSaleResponse response) {
    // Parse the flash sale end time
    // Expected format: "10/10/2025 15:35" (MM/dd/yyyy HH:mm)
    DateTime endTime;

    try {
      // Parse date string: "10/10/2025 15:35"
      final parts = response.flashSaleEndTime.split(' ');
      final datePart = parts[0]; // "10/10/2025"
      final timePart = parts[1]; // "15:35"

      final dateParts = datePart.split('/');
      final month = int.parse(dateParts[0]);
      final day = int.parse(dateParts[1]);
      final year = int.parse(dateParts[2]);

      final timeParts = timePart.split(':');
      final hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);

      endTime = DateTime(year, month, day, hour, minute);
    } catch (e) {
      // Fallback to current time + 24 hours if parsing fails
      endTime = DateTime.now().add(const Duration(hours: 24));
    }

    // Convert product responses to domain models
    final products = response.data
        .map((productResponse) => productResponse.toDomain())
        .toList();

    return FlashSale(endTime: endTime, products: products);
  }
}
