import 'package:flutter/material.dart';
import '../models/food_item.dart';

class PopularScreen extends StatelessWidget {
  final List<FoodItem> foods;
  final ValueChanged<FoodItem> onSelectItem;
  final ValueChanged<FoodItem> onAddToCart;

  const PopularScreen({
    super.key,
    required this.foods,
    required this.onSelectItem,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final popular = foods.where((f) => f.isPopular).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Popular Foods')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: popular.length,
        itemBuilder: (context, index) {
          final item = popular[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              onTap: () => onSelectItem(item),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('★ ${item.rating} • \$${item.price.toStringAsFixed(2)}'),
              trailing: FilledButton(
                onPressed: () => onAddToCart(item),
                child: const Text('Add'),
              ),
            ),
          );
        },
      ),
    );
  }
}
