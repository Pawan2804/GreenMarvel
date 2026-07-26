class Product {
  final String id;
  final String category;
  final String name;
  final String brand;
  final String weight;
  final double mrp;
  final double sellingPrice;
  final double rating;
  final String image;
  final bool inStock;

  Product({
    required this.id,
    required this.category,
    required this.name,
    required this.brand,
    required this.weight,
    required this.mrp,
    required this.sellingPrice,
    required this.rating,
    required this.image,
    required this.inStock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["id"],
      category: json["category"],
      name: json["name"],
      brand: json["brand"],
      weight: json["weight"],
      mrp: (json["mrp"] as num).toDouble(),
      sellingPrice: (json["sellingPrice"] as num).toDouble(),
      rating: (json["rating"] as num).toDouble(),
      image: json["image"],
      inStock: json["inStock"],
    );
  }
}