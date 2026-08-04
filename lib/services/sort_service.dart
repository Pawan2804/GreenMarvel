import '../models/product.dart';

class SortService {
  SortService._();

  static List<Product> sortProducts({
    required List<Product> products,
    String? sortBy,
  }) {
    List<Product> sorted = List.from(products);

    switch (sortBy) {
      case 'Price Low → High':
        sorted.sort((a, b) =>
            a.sellingPrice.compareTo(
                b.sellingPrice));
        break;

      case 'Price High → Low':
        sorted.sort((a, b) =>
            b.sellingPrice.compareTo(
                a.sellingPrice));
        break;

      case 'A–Z':
        sorted.sort((a, b) =>
            a.name.compareTo(b.name));
        break;

      case 'Z–A':
        sorted.sort((a, b) =>
            b.name.compareTo(a.name));
        break;

      case 'Highest Rating':
        sorted.sort((a, b) =>
            b.rating.compareTo(a.rating));
        break;

      default:
        break;
    }

    return sorted;
  }
}