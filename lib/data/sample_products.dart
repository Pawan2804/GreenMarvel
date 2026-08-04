import '../models/product.dart';

final List<Product> sampleProducts = [
  Product(
    id: "DH001",
    category: "Organic Groceries",
    name: "Toor Dal",
    brand: "DeHaat Honest Farms",
    weight: "1 Kg",
    mrp: 230,
    sellingPrice: 210,
    rating: 4.8,
    image: "assets/images/products/toor_dal.jpg",
    inStock: true,
  ),

  Product(
    id: "DH002",
    category: "Organic Groceries",
    name: "Moong Dal",
    brand: "DeHaat Honest Farms",
    weight: "1 Kg",
    mrp: 210,
    sellingPrice: 195,
    rating: 4.7,
    image: "",
    inStock: true,
  ),

  Product(
    id: "DH003",
    category: "Organic Groceries",
    name: "Chana Dal",
    brand: "DeHaat Honest Farms",
    weight: "1 Kg",
    mrp: 195,
    sellingPrice: 180,
    rating: 4.6,
    image: "",
    inStock: true,
  ),
];