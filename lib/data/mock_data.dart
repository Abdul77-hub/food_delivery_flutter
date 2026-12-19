import '../models/food_item.dart';

final List<FoodItem> initialMockFoods = [
  FoodItem(
    id: '1',
    name: 'Classic Cheese Burger',
    category: 'Burgers',
    price: 8.99,
    rating: 4.8,
    prepTime: '15-20 min',
    description: 'Hilib duban oo macaan, farmaajo dhalaalay, ansalaato iyo suugo gaar ah.',
    isPopular: true,
  ),
  FoodItem(
    id: '2',
    name: 'Margherita Pizza',
    category: 'Pizza',
    price: 11.50,
    rating: 4.7,
    prepTime: '20-25 min',
    description: 'Cajiin foorno lagu dubay, yaanyo cusub, mozzarella iyo rayxaan.',
    isPopular: true,
  ),
  FoodItem(
    id: '3',
    name: 'Crispy Chicken Wrap',
    category: 'Wraps',
    price: 7.25,
    rating: 4.6,
    prepTime: '10-15 min',
    description: 'Digaag qallalan oo la duubay, khudaar cusub iyo suugo toonta leh.',
    isPopular: false,
  ),
  FoodItem(
    id: '4',
    name: 'Mango Berry Smoothie',
    category: 'Drinks',
    price: 4.50,
    rating: 4.9,
    prepTime: '5-10 min',
    description: 'Cambe qabow iyo miro isku jira oo nafaqo leh.',
    isPopular: true,
  ),
];
