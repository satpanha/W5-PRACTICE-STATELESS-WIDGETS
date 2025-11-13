import 'package:flutter/material.dart';

class ProductCardPage extends StatelessWidget {
  const ProductCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.blue,
        child: Column(
          children: const [
            CustomCard(
              title: 'Dart',
              label: 'The best object language',
              imagePath: 'assets/ex3/dart.png',
            ),
            SizedBox(height: 12),
            CustomCard(
              title: 'Flutter',
              label: 'The best mobile widget library',
              imagePath: 'assets/ex3/flutter.png',
            ),
            SizedBox(height: 12),
            CustomCard(
              title: 'Firebase',
              label: 'The best cloud database',
              imagePath: 'assets/ex3/firebase.png',
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  final String title;
  final String label;
  final String imagePath;

  const CustomCard({
    super.key,
    required this.title,
    required this.label,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
