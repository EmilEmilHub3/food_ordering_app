import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dish.dart';

class DishService {
  final String baseUrl = 'http://localhost:3000';

  Future<List<Dish>> getDishes() async {
    final response = await http.get(Uri.parse('$baseUrl/dishes'));

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);

      return jsonData.map((e) {
        return Dish(
          name: e['name'],
          description: e['description'],
          imagePath: '$baseUrl${e['imagePath']}',
          category: e['category'],
          price: (e['price'] as num).toDouble(),
        );
      }).toList();
    } else {
      throw Exception('Failed to load dishes');
    }
  }
}