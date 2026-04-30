import 'package:flutter/material.dart';
import '../models/dish.dart';

class CartScreen extends StatefulWidget {
  final List<Dish> cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double getTotalPrice() {
    double total = 0;

    for (final dish in widget.cart) {
      total += dish.price;
    }

    return total;
  }

  void removeFromCart(Dish dish) {
    setState(() {
      widget.cart.remove(dish);
    });
  }

  void placeOrder() {
    setState(() {
      widget.cart.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
      ),
      body: widget.cart.isEmpty
          ? const Center(
              child: Text('Your cart is empty'),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      final dish = widget.cart[index];

                      return ListTile(
                        title: Text(dish.name),
                        subtitle: Text('${dish.price.toStringAsFixed(2)} kr.'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            removeFromCart(dish);
                          },
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: ${getTotalPrice().toStringAsFixed(2)} kr.',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: placeOrder,
                        child: const Text('Place order'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}