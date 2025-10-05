import 'package:flutter/material.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';

// Example showing difference between fixed height and content-based height
class FlashSaleCardExample extends StatelessWidget {
  const FlashSaleCardExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flash Sale Card Height Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Content-based Height (Flash Sale Cards)
            const Text(
              'Flash Sale Cards (Content-based Height):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200, // Container height for scrolling
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final titles = [
                    'Short',
                    'Medium Length',
                    'Very Long Product Title',
                    'Tiny',
                  ];
                  return ProductCardFactory.flashSaleCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: '\$19.99',
                    originalPrice: '\$39.99',
                    discount: '-50%',
                    onTap: () => print('Flash sale ${titles[index]} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Fixed MinHeight (Regular Discount Cards)
            const Text(
              'Regular Discount Cards (Fixed MinHeight: 190px):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final titles = [
                    'Short',
                    'Medium Length',
                    'Very Long Product Title',
                    'Tiny',
                  ];
                  return ProductCardFactory.discountCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: '\$19.99',
                    originalPrice: '\$39.99',
                    discount: '-50%',
                    minHeight: 190,
                    onTap: () =>
                        print('Regular discount ${titles[index]} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Comparison in Grid
            const Text(
              'Grid Comparison:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            const Text(
              'Flash Sale Cards (Content Height):',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
              children: List.generate(4, (index) {
                final titles = [
                  'Short',
                  'Medium Length Product',
                  'Very Long Product Title Here',
                  'Tiny',
                ];
                return ProductCardFactory.flashSaleCard(
                  imageUrl:
                      'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                  title: titles[index],
                  price: '\$${15 + index * 5}.99',
                  originalPrice: '\$${30 + index * 10}.99',
                  discount: '-50%',
                  onTap: () => print('Grid flash sale ${index + 1} tapped'),
                );
              }),
            ),

            const SizedBox(height: 24),

            const Text(
              'Regular Cards (Fixed MinHeight: 180px):',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
              children: List.generate(4, (index) {
                final titles = [
                  'Short',
                  'Medium Length Product',
                  'Very Long Product Title Here',
                  'Tiny',
                ];
                return ProductCardFactory.discountCard(
                  imageUrl:
                      'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                  title: titles[index],
                  price: '\$${15 + index * 5}.99',
                  originalPrice: '\$${30 + index * 10}.99',
                  discount: '-50%',
                  minHeight: 180,
                  onTap: () => print('Grid regular ${index + 1} tapped'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
