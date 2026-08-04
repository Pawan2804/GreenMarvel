import '../models/product.dart';

class SearchService {
  SearchService._();

  /// Filters products based on search text.
  static List<Product> filterProducts({
    required List<Product> products,
    String searchText = '',
    String? category,
    String? brand,
  }) {
    Iterable<Product> filtered = products;

    // Category Filter
    if (category != null && category.isNotEmpty) {
      filtered = filtered.where(
        (p) => p.category.toLowerCase() == category.toLowerCase(),
      );
    }

    // Brand Filter
    if (brand != null && brand.isNotEmpty) {
      filtered = filtered.where(
        (p) => p.brand.toLowerCase() == brand.toLowerCase(),
      );
    }

    // Search Filter
    if (searchText.trim().isNotEmpty) {
      final query = searchText.toLowerCase().trim();

      filtered = filtered.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.brand.toLowerCase().contains(query) ||
            p.category.toLowerCase().contains(query) ||
            p.weight.toLowerCase().contains(query);
      });
    }

    return filtered.toList();
  }
}