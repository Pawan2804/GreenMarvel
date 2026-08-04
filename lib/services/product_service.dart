import 'package:flutter/services.dart';
import 'package:csv/csv.dart';

import '../models/product.dart';

class ProductService {
  Future<List<Product>> loadProducts() async {
    final csvString =
        await rootBundle.loadString('assets/data/products.csv');

    final List<List<dynamic>> csvTable = const CsvToListConverter(
      shouldParseNumbers: false,
    ).convert(csvString);

    List<Product> products = [];

    // Skip header row
    for (int i = 1; i < csvTable.length; i++) {
      final row = csvTable[i];

      if (row.length < 11) continue;

      products.add(
        Product(
          id: row[4].toString().trim(),              // SKU CODE
          category: row[2].toString().trim(),        // Main Category
          name: row[5].toString().trim(),            // Product Name
          brand: row[1].toString().trim(),           // Brand
          weight: row[7].toString().trim(),          // Pack Size
          mrp: double.tryParse(row[8].toString()) ?? 0,
          sellingPrice: double.tryParse(row[9].toString()) ?? 0,

          // Default values until these are added to the CSV
          rating: 4.5,
          image: row[10].toString().trim(),
          inStock: true,
        ),
      );
    }

    return products;
  }
}