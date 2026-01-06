/// Represents a product record as returned by the API.
class Product {
  final String id;
  final String name;
  final num price;
  final String description;
  final int rating;
  final String category;
  final bool available;
  final String quantity;
  final String photo;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.rating,
    required this.category,
    required this.available,
    required this.quantity,
    required this.photo,
  });

  /// Creates a [Product] from a JSON map.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      description: json['description'] ?? '',
      rating: json['rating'] is int
          ? json['rating']
          : int.tryParse(json['rating']?.toString() ?? '0') ?? 0,
      category: json['category'] ?? '',
      available: json['available'] == true ||
          json['available'] == 'true' ||
          json['available'] == 1,
      quantity: json['quantity']?.toString() ?? '',
      photo: json['photo'] ?? '',
    );
  }

  /// Converts this instance to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'rating': rating,
      'category': category,
      'available': available,
      'quantity': quantity,
      'photo': photo,
    };
  }
}