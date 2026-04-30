import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../services/dish_service.dart';
import '../widgets/dish_card.dart';
import 'cart_screen.dart';

class DishListScreen extends StatefulWidget {
  const DishListScreen({super.key});

  @override
  State<DishListScreen> createState() => _DishListScreenState();
}

class _DishListScreenState extends State<DishListScreen> {
  final DishService service = DishService();
  final List<Dish> cart = [];

  String selectedCategory = 'All';

  late Future<List<Dish>> futureDishes;

  @override
  void initState() {
    super.initState();
    futureDishes = service.getDishes();
  }

  void addToCart(Dish dish) {
    setState(() {
      cart.add(dish);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${dish.name} added to cart'),
      ),
    );
  }

  List<Dish> filterDishes(List<Dish> dishes) {
    if (selectedCategory == 'All') return dishes;

    return dishes
        .where((dish) => dish.category == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Food Menu - Cart: ${cart.length}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(cart: cart),
                ),
              );

              setState(() {});
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: DropdownButton<String>(
              value: selectedCategory,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All categories')),
                DropdownMenuItem(value: 'Italian', child: Text('Italian')),
                DropdownMenuItem(value: 'American', child: Text('American')),
                DropdownMenuItem(value: 'Japanese', child: Text('Japanese')),
                DropdownMenuItem(value: 'Mexican', child: Text('Mexican')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Dish>>(
              future: futureDishes,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final dishes = filterDishes(snapshot.data!);

                return ListView.builder(
                  itemCount: dishes.length,
                  itemBuilder: (context, index) {
                    final dish = dishes[index];

                    return DishCard(
                      dish: dish,
                      onAddToCart: () {
                        addToCart(dish);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}