import 'package:flutter/material.dart';
import '../models/food_item.dart';

class CartScreen extends StatelessWidget {
  final List<FoodItem> foods;
  final Map<String, int> cart;
  final void Function(String foodId, int delta) onUpdateQuantity;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.foods,
    required this.cart,
    required this.onUpdateQuantity,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final entries = cart.entries.where((e) => e.value > 0).toList();
    double subtotal = 0;
    for (final entry in entries) {
      final item = foods.firstWhere((f) => f.id == entry.key);
      subtotal += item.price * entry.value;
    }

    if (entries.isEmpty) {
      return const Center(child: Text('Gaarigaagu waa maran yahay'));
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final item = foods.firstWhere((f) => f.id == entry.key);
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('\$${item.price.toStringAsFixed(2)} midkiiba'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () => onUpdateQuantity(item.id, -1),
                      ),
                      Text('${entry.value}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => onUpdateQuantity(item.id, 1),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Wadarta Guud:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('\$${subtotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onCheckout,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Gudbi Dalabka (Checkout)'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
