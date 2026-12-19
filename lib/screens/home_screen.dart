import 'package:flutter/material.dart';
import '../models/food_item.dart';

class HomeScreen extends StatefulWidget {
  final List<FoodItem> foods;
  final ValueChanged<FoodItem> onSelectItem;
  final ValueChanged<FoodItem> onAddToCart;
  final ValueChanged<String> onToggleFavorite;
  final VoidCallback onOpenPopular;
  final VoidCallback onOpenCategories;

  const HomeScreen({
    super.key,
    required this.foods,
    required this.onSelectItem,
    required this.onAddToCart,
    required this.onToggleFavorite,
    required this.onOpenPopular,
    required this.onOpenCategories,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.foods.where((item) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return item.name.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cunto Dalbasho', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                Text('Dooro cuntada aad rabto maanta', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
              ],
            ),
            Row(
              children: [
                TextButton(onPressed: widget.onOpenCategories, child: const Text('Categories')),
                TextButton(onPressed: widget.onOpenPopular, child: const Text('Popular')),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          onChanged: (val) => setState(() => _query = val),
          decoration: InputDecoration(
            hintText: 'Ka raadi cunto ama nooc...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 16),
        ...filtered.map(
          (item) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              onTap: () => widget.onSelectItem(item),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${item.category} • ${item.prepTime} • ★ ${item.rating}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('\$${item.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(item.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                    onPressed: () => widget.onToggleFavorite(item.id),
                  ),
                  FilledButton.tonal(
                    onPressed: () => widget.onAddToCart(item),
                    child: const Text('Add'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
