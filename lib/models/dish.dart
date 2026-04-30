class Dish {
  final String name;
  final String description;
  final String imagePath;
  final String category;
  final double price;

  Dish({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.category,
    required this.price,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      name: json['name'],
      description: json['description'],
      imagePath: json['imagePath'],
      category: json['category'],
      price: json['price'].toDouble(),
    );
  }
}