import 'package:flutter/material.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';

// Example showing ProductCard with different minHeight values
class ProductCardMinHeightExample extends StatelessWidget {
  const ProductCardMinHeightExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProductCard MinHeight Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Default MinHeight Cards
            const Text(
              'Default MinHeight (180px):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ProductCardFactory.newItemCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Short Title ${index + 1}',
                    price: '\$29.99',
                    onTap: () =>
                        print('Default height card ${index + 1} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Custom MinHeight Cards
            const Text(
              'Custom MinHeight (220px):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ProductCardFactory.newItemCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Custom Height ${index + 1}',
                    price: '\$45.99',
                    minHeight: 220,
                    onTap: () =>
                        print('Custom height card ${index + 1} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Small Cards with MinHeight
            const Text(
              'Small Cards with MinHeight (150px):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return ProductCardFactory.smallCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Small ${index + 1}',
                    price: '\$19.99',
                    minHeight: 150,
                    onTap: () => print('Small card ${index + 1} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Discount Cards with MinHeight
            const Text(
              'Discount Cards with MinHeight (200px):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ProductCardFactory.discountCard(
                    imageUrl:
                        'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                    title: 'Flash Sale ${index + 1}',
                    price: '\$24.99',
                    originalPrice: '\$49.99',
                    discount: '-50%',
                    minHeight: 200,
                    onTap: () => print('Discount card ${index + 1} tapped'),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Grid with Consistent MinHeight
            const Text(
              'Grid with Consistent MinHeight (180px):',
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
              children: List.generate(4, (index) {
                final titles = [
                  'Short',
                  'Medium Length Title',
                  'Very Long Product Title That Might Wrap',
                  'Another Short',
                ];

                return ProductCardFactory.customCard(
                  imageUrl:
                      'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                  title: titles[index],
                  price: '\$${(index + 1) * 15}.99',
                  minHeight: 180,
                  width: double.infinity,
                  margin: EdgeInsets.zero,
                  onTap: () => print('Grid card ${index + 1} tapped'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
