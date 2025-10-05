import 'package:flutter/material.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

// Example usage of ProductCard widget with discount functionality
class ProductCardDiscountExamples extends StatelessWidget {
  const ProductCardDiscountExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Card Discount Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Regular Product Cards (No Discount)
            const Text(
              'Regular Products:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  final titles = [
                    'Regular Item 1',
                    'Regular Item 2',
                    'Regular Item 3',
                  ];
                  final prices = ['\$29.99', '\$45.99', '\$19.99'];

                  return ProductCardFactory.newItemCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: prices[index],
                    onTap: () => print('${titles[index]} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Discount Cards using discountCard factory
            const Text(
              'Flash Sale Items (Discount Cards):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final titles = [
                    'Flash Sale 1',
                    'Flash Sale 2',
                    'Flash Sale 3',
                    'Flash Sale 4',
                  ];
                  final prices = ['\$19.99', '\$29.99', '\$15.99', '\$39.99'];
                  final originalPrices = [
                    '\$39.99',
                    '\$59.99',
                    '\$31.99',
                    '\$79.99',
                  ];
                  final discounts = ['-50%', '-50%', '-50%', '-50%'];
                  final colors = [
                    Colors.red,
                    Colors.orange,
                    Colors.purple,
                    Colors.pink,
                  ];

                  return ProductCardFactory.discountCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: prices[index],
                    originalPrice: originalPrices[index],
                    discount: discounts[index],
                    
                    onTap: () => print('${titles[index]} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Mixed Cards (Some with discount, some without)
            const Text(
              'Mixed Products (Some with Discounts):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  final titles = [
                    'Item 1',
                    'Sale Item 2',
                    'Item 3',
                    'Sale Item 4',
                    'Item 5',
                  ];
                  final prices = [
                    '\$25.99',
                    '\$19.99',
                    '\$35.99',
                    '\$29.99',
                    '\$15.99',
                  ];

                  // Add discount to items at index 1 and 3
                  if (index == 1 || index == 3) {
                    final originalPrices = ['\$39.99', '\$59.99'];
                    final discounts = ['-50%', '-50%'];
                    final discountIndex = index == 1 ? 0 : 1;

                    return ProductCardFactory.newItemCard(
                      imageUrl:
                          'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                      title: titles[index],
                      price: prices[index],
                      originalPrice: originalPrices[discountIndex],
                      discount: discounts[discountIndex],
                     
                      onTap: () => print('${titles[index]} tapped'),
                    );
                  } else {
                    return ProductCardFactory.newItemCard(
                      imageUrl:
                          'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                      title: titles[index],
                      price: prices[index],
                      onTap: () => print('${titles[index]} tapped'),
                    );
                  }
                },
              ),
            ),

            const SizedBox(height: 32),

            // Custom Discount Cards with different colors
            const Text(
              'Custom Discount Colors:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final colors = [
                    Colors.green,
                    Colors.blue,
                    Colors.purple,
                    Colors.orange,
                  ];
                  final discounts = ['-25%', '-30%', '-40%', '-15%'];

                  return ProductCardFactory.customCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Custom Discount ${index + 1}',
                    price: '\$${(index + 1) * 20}.00',
                    originalPrice: '\$${(index + 1) * 30}.00',
                    discount: discounts[index],
                   
                    width: 160,
                    imageHeight: 120,
                    borderRadius: BorderRadius.circular(AppSize.s20),
                    titleStyle: getBoldStyle(
                      fontSize: FontSize.s14,
                      color: colors[index],
                    ),
                    onTap: () => print('Custom discount ${index + 1} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Grid Layout with Discounts
            const Text(
              'Grid with Discounts:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.7,
              children: List.generate(6, (index) {
                final hasDiscount =
                    index % 2 == 0; // Every other item has discount

                return ProductCardFactory.customCard(
                  imageUrl:
                      'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                  title: 'Grid Item ${index + 1}',
                  price: '\$${(index + 1) * 15}.00',
                  originalPrice: hasDiscount
                      ? '\$${(index + 1) * 25}.00'
                      : null,
                  discount: hasDiscount ? '-40%' : null,
                  
                  width: double.infinity,
                  margin: EdgeInsets.zero,
                  onTap: () => print('Grid item ${index + 1} tapped'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
