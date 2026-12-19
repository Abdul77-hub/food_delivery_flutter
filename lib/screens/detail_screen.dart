import 'package:flutter/material.dart';
import '../models/food_item.dart';

class DetailScreen extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onAddToCart;
  final VoidCallback onToggleFavorite;

  const DetailScreen({
    super.key,
    required this.item,
    required this.onAddToCart,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        actions: [
          IconButton(
            icon: Icon(item.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
            onPressed: onToggleFavorite,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.deepOrange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.fastfood, size: 72, color: Colors.deepOrange),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                Text('\$${item.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text('${item.category} • ★ ${item.rating} • ${item.prepTime}'),
            const SizedBox(height: 16),
            Text(item.description, style: Theme.of(context).textTheme.bodyLarge),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onAddToCart,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Ku dar Gaariga (Add to Cart)'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
