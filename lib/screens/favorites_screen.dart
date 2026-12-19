import 'package:flutter/material.dart';
import '../models/food_item.dart';

class FavoritesScreen extends StatelessWidget {
  final List<FoodItem> foods;
  final ValueChanged<FoodItem> onSelectItem;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<FoodItem> onAddToCart;

  const FavoritesScreen({
    super.key,
    required this.foods,
    required this.onSelectItem,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    if (foods.isEmpty) {
      return const Center(child: Text('Weli wax cunto ah kuma aadan darin Favorites'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: foods.length,
      itemBuilder: (context, index) {
        final item = foods[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            onTap: () => onSelectItem(item),
            title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${item.category} • \$${item.price.toStringAsFixed(2)}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => onToggleFavorite(item.id),
                ),
                FilledButton.tonal(
                  onPressed: () => onAddToCart(item),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
