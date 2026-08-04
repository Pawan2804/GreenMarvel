import 'package:flutter/services.dart';
import 'package:csv/csv.dart';

class CsvProduct {
  final String srNo;
  final String brand;
  final String mainCategory;
  final String subCategory;
  final String skuCode;
  final String productName;
  final String hsnCode;
  final String packSize;
  final double mrp;
  final double sellingPrice;

  CsvProduct({
    required this.srNo,
    required this.brand,
    required this.mainCategory,
    required this.subCategory,
    required this.skuCode,
    required this.productName,
    required this.hsnCode,
    required this.packSize,
    required this.mrp,
    required this.sellingPrice,
  });

  factory CsvProduct.fromRow(List<dynamic> row) {
    return CsvProduct(
      srNo: row[0].toString(),
      brand: row[1].toString(),
      mainCategory: row[2].toString(),
      subCategory: row[3].toString(),
      skuCode: row[4].toString(),
      productName: row[5].toString(),
      hsnCode: row[6].toString(),
      packSize: row[7].toString(),
      mrp: double.tryParse(row[8].toString()) ?? 0,
      sellingPrice: double.tryParse(row[9].toString()) ?? 0,
    );
  }
}

class CsvProductService {
  static Future<List<CsvProduct>> loadProducts() async {
    final csvString =
        await rootBundle.loadString('assets/data/products.csv');

    final csvTable = const CsvToListConverter(
      eol: '\n',
      shouldParseNumbers: false,
    ).convert(csvString);

    List<CsvProduct> products = [];

    for (int i = 1; i < csvTable.length; i++) {
      final row = csvTable[i];

      if (row.length < 10) continue;

      products.add(CsvProduct.fromRow(row));
    }

    return products;
  }
}