import 'package:flutter/material.dart';
import 'data/mock_data.dart';
import 'models/food_item.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/popular_screen.dart';
import 'screens/profile_screen.dart';
import 'widgets/navbar.dart';

void main() {
  runApp(const FoodDeliveryApp());
}

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainShellScreen(),
    );
  }
}

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _navIndex = 0;
  final List<FoodItem> _foods = List.of(initialMockFoods);
  final Map<String, int> _cart = {};

  void _showToast(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _addToCart(FoodItem item) {
    setState(() {
      _cart[item.id] = (_cart[item.id] ?? 0) + 1;
    });
    _showToast('${item.name} ayaa lagu daray gaariga');
  }

  void _updateQuantity(String foodId, int delta) {
    setState(() {
      final current = _cart[foodId] ?? 0;
      final next = current + delta;
      if (next <= 0) {
        _cart.remove(foodId);
      } else {
        _cart[foodId] = next;
      }
    });
  }

  void _toggleFavorite(String foodId) {
    setState(() {
      final idx = _foods.indexWhere((f) => f.id == foodId);
      if (idx != -1) {
        _foods[idx].isFavorite = !_foods[idx].isFavorite;
      }
    });
  }

  void _openDetail(FoodItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          item: item,
          onAddToCart: () => _addToCart(item),
          onToggleFavorite: () => _toggleFavorite(item.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalCartItems = _cart.values.fold<int>(0, (sum, qty) => sum + qty);

    final tabs = [
      HomeScreen(
        foods: _foods,
        onSelectItem: _openDetail,
        onAddToCart: _addToCart,
        onToggleFavorite: _toggleFavorite,
        onOpenPopular: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PopularScreen(
                foods: _foods,
                onSelectItem: _openDetail,
                onAddToCart: _addToCart,
              ),
            ),
          );
        },
        onOpenCategories: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => CategoriesScreen(
                foods: _foods,
                onSelectItem: _openDetail,
              ),
            ),
          );
        },
      ),
      FavoritesScreen(
        foods: _foods.where((f) => f.isFavorite).toList(),
        onSelectItem: _openDetail,
        onToggleFavorite: _toggleFavorite,
        onAddToCart: _addToCart,
      ),
      CartScreen(
        foods: _foods,
        cart: _cart,
        onUpdateQuantity: _updateQuantity,
        onCheckout: () {
          setState(() => _cart.clear());
          _showToast('Dalabkaaga waa la diray! Mahadsanid.');
        },
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(child: tabs[_navIndex]),
      bottomNavigationBar: AppNavbar(
        currentIndex: _navIndex,
        cartCount: totalCartItems,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}
