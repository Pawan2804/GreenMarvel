import '../models/product.dart';

class FilterService {
  FilterService._();

  static List<Product> filterProducts({
    required List<Product> products,
    String? brand,
    String? packSize,
    String? availability,
    String? priceRange,
  }) {
    List<Product> filtered = List.from(products);

    //==========================================
    // BRAND
    //==========================================

    if (brand != null &&
        brand.isNotEmpty &&
        brand != 'All') {
      filtered = filtered.where((product) {
        return product.brand
                .toLowerCase() ==
            brand.toLowerCase();
      }).toList();
    }

    //==========================================
    // PACK SIZE
    //==========================================

    if (packSize != null &&
        packSize.isNotEmpty &&
        packSize != 'All') {
      filtered = filtered.where((product) {
        return product.weight
                .toLowerCase() ==
            packSize.toLowerCase();
      }).toList();
    }

    //==========================================
    // AVAILABILITY
    //==========================================

    if (availability == 'In Stock') {
      filtered = filtered.where((product) {
        return product.inStock;
      }).toList();
    }

    if (availability == 'Out of Stock') {
      filtered = filtered.where((product) {
        return !product.inStock;
      }).toList();
    }

    //==========================================
    // PRICE
    //==========================================

    switch (priceRange) {
      case 'Below ₹100':
        filtered = filtered.where((product) {
          return product.sellingPrice < 100;
        }).toList();
        break;

      case '₹100–₹250':
        filtered = filtered.where((product) {
          return product.sellingPrice >= 100 &&
              product.sellingPrice <= 250;
        }).toList();
        break;

      case '₹250–₹500':
        filtered = filtered.where((product) {
          return product.sellingPrice > 250 &&
              product.sellingPrice <= 500;
        }).toList();
        break;

      case 'Above ₹500':
        filtered = filtered.where((product) {
          return product.sellingPrice > 500;
        }).toList();
        break;
    }

    return filtered;
  }
}