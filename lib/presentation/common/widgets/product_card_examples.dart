import 'package:flutter/material.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

// Example usage of ProductCard widget
class ProductCardExamples extends StatelessWidget {
  const ProductCardExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Card Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Standard New Item Cards
            const Text(
              'New Item Cards:',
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
                    'Premium Shoes',
                    'Designer Bag',
                    'Smart Watch',
                  ];
                  final prices = ['\$89.99', '\$149.99', '\$299.99'];

                  return ProductCardFactory.newItemCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: prices[index],
                    onTap: () {
                      print('${titles[index]} tapped');
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Small Product Cards
            const Text(
              'Small Cards:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return ProductCardFactory.smallCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Item ${index + 1}',
                    price: '\$${(index + 1) * 25}.00',
                    onTap: () {
                      print('Small card ${index + 1} tapped');
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Large Product Cards
            const Text(
              'Large Cards:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 2,
                itemBuilder: (context, index) {
                  final titles = ['Premium Collection', 'Luxury Edition'];
                  final prices = ['\$499.99', '\$699.99'];

                  return ProductCardFactory.largeCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: titles[index],
                    price: prices[index],
                    onTap: () {
                      print('${titles[index]} tapped');
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Custom Styled Cards
            const Text(
              'Custom Styled Cards:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  final colors = [Colors.red, Colors.blue, Colors.green];

                  return ProductCardFactory.customCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Custom Product ${index + 1}',
                    price: '\$${(index + 1) * 75}.00',
                    width: 160,
                    imageHeight: 120,
                    borderRadius: BorderRadius.circular(AppSize.s20),
                    titleStyle: getBoldStyle(
                      fontSize: FontSize.s14,
                      color: colors[index],
                    ),
                    priceStyle: getBoldStyle(
                      fontSize: FontSize.s18,
                      color: colors[index],
                    ),
                    onTap: () {
                      print('Custom card ${index + 1} tapped');
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Grid Layout Example
            const Text(
              'Grid Layout:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
              children: List.generate(4, (index) {
                return ProductCardFactory.customCard(
                  imageUrl:
                      'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                  title: 'Grid Item ${index + 1}',
                  price: '\$${(index + 1) * 45}.00',
                  width: double.infinity,
                  margin: EdgeInsets.zero,
                  onTap: () {
                    print('Grid item ${index + 1} tapped');
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
