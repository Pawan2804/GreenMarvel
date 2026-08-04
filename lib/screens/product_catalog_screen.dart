import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../models/product_catalog_arguments.dart';
import '../providers/cart_provider.dart';
import '../services/filter_service.dart';
import '../services/product_service.dart';
import '../services/search_service.dart';
import '../services/sort_service.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/product_tile.dart';

class ProductCatalogScreen extends StatefulWidget {
  final ProductCatalogArguments arguments;

  const ProductCatalogScreen({
    super.key,
    required this.arguments,
  });

  @override
  State<ProductCatalogScreen> createState() =>
      _ProductCatalogScreenState();
}

class _ProductCatalogScreenState
    extends State<ProductCatalogScreen> {
  late Future<List<Product>> products;

  final TextEditingController _searchController =
      TextEditingController();

  String _searchText = "";

  String _selectedBrand = "All";
  String _selectedPackSize = "All";
  String _selectedAvailability = "All";
  String _selectedPriceRange = "All";
  String _selectedSort = "Popularity";

  @override
  void initState() {
    super.initState();

    _searchText = widget.arguments.searchText ?? "";
    _searchController.text = _searchText;

    products = ProductService().loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String getCategoryName(String? key) {
    switch (key) {
      case "organic":
        return "Organic Products";

      case "millet":
        return "Millet Meals";

      case "dairy":
        return "Dairy Products";

      case "cold-pressed-oils":
        return "Cold Pressed Oils";

      default:
        return "";
    }
  }

  String getCategoryTitle(String? key) {
    switch (key) {
      case "organic":
        return "Organic Products";

      case "millet":
        return "Millet Meals";

      case "dairy":
        return "Dairy Products";

      case "cold-pressed-oils":
        return "Cold Pressed Oils";

      default:
        return "Product Catalog";
    }
  }

  List<Product> _filterProducts(
      List<Product> allProducts) {
    List<Product> productsByCategory =
        allProducts;

    final category =
        getCategoryName(widget.arguments.category);

    if (category.isNotEmpty) {
      productsByCategory =
          productsByCategory.where((product) {
        return product.category.toLowerCase() ==
            category.toLowerCase();
      }).toList();
    }

    productsByCategory =
        SearchService.filterProducts(
      products: productsByCategory,
      searchText: _searchText,
    );

    productsByCategory =
        FilterService.filterProducts(
      products: productsByCategory,
      brand: _selectedBrand,
      packSize: _selectedPackSize,
      availability: _selectedAvailability,
      priceRange: _selectedPriceRange,
    );

    productsByCategory =
        SortService.sortProducts(
      products: productsByCategory,
      sortBy: _selectedSort,
    );

    return productsByCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF6F8F4),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          getCategoryTitle(widget.arguments.category),
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.shopping_cart,
                    ),
                    onPressed: () {
                      context.go('/cart');
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding:
                            const EdgeInsets.all(4),
                        decoration:
                            const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints:
                            const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          cart.itemCount.toString(),
                          textAlign:
                              TextAlign.center,
                          style:
                              const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          final allProducts =
              snapshot.data ?? [];

          final filteredProducts =
              _filterProducts(allProducts);

          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.fromLTRB(
                        12, 12, 12, 6),
                child: ProductSearchBar(
                  controller:
                      _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchText = value;
                    });
                  },
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child:
                          OutlinedButton.icon(
                        onPressed: () {
                          _showFilterDialog();
                        },
                        icon: const Icon(
                          Icons.filter_alt_outlined,
                        ),
                        label:
                            const Text("Filter"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child:
                          OutlinedButton.icon(
                        onPressed: () {
                          _showSortDialog();
                        },
                        icon:
                            const Icon(Icons.sort),
                        label:
                            const Text("Sort"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding:
                    const EdgeInsets.symmetric(
                        horizontal: 12),
                child: Align(
                  alignment:
                      Alignment.centerLeft,
                  child: Text(
                    "Showing ${filteredProducts.length} of ${allProducts.length} Products",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: GridView.builder(
                  padding:
                      const EdgeInsets.all(8),
                  itemCount:
                      filteredProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    mainAxisExtent: 320,
                  ),
                  itemBuilder:
                      (context, index) {
                    return ProductTile(
                      product:
                          filteredProducts[
                              index],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }  //=========================================================
  // FILTER DIALOG
  //=========================================================

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        String brand = _selectedBrand;
        String packSize = _selectedPackSize;
        String availability = _selectedAvailability;
        String priceRange = _selectedPriceRange;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        "Filter Products",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // BRAND

                    const Text(
                      "Brand",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    DropdownButton<String>(
                      isExpanded: true,
                      value: brand,
                      items: const [
                        DropdownMenuItem(
                          value: "All",
                          child: Text("All"),
                        ),
                        DropdownMenuItem(
                          value: "DeHaat",
                          child: Text("DeHaat"),
                        ),
                        DropdownMenuItem(
                          value: "Amul",
                          child: Text("Amul"),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          brand = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    // PRICE

                    const Text(
                      "Price",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    DropdownButton<String>(
                      isExpanded: true,
                      value: priceRange,
                      items: const [
                        DropdownMenuItem(
                          value: "All",
                          child: Text("All"),
                        ),
                        DropdownMenuItem(
                          value: "Below ₹100",
                          child: Text(
                            "Below ₹100",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "₹100–₹250",
                          child: Text(
                            "₹100–₹250",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "₹250–₹500",
                          child: Text(
                            "₹250–₹500",
                          ),
                        ),
                        DropdownMenuItem(
                          value: "Above ₹500",
                          child: Text(
                            "Above ₹500",
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          priceRange = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    // PACK SIZE

                    const Text(
                      "Pack Size",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    DropdownButton<String>(
                      isExpanded: true,
                      value: packSize,
                      items: const [
                        DropdownMenuItem(
                          value: "All",
                          child: Text("All"),
                        ),
                        DropdownMenuItem(
                          value: "100GM",
                          child: Text("100GM"),
                        ),
                        DropdownMenuItem(
                          value: "200GM",
                          child: Text("200GM"),
                        ),
                        DropdownMenuItem(
                          value: "500GM",
                          child: Text("500GM"),
                        ),
                        DropdownMenuItem(
                          value: "1KG",
                          child: Text("1KG"),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          packSize = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    // AVAILABILITY

                    const Text(
                      "Availability",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    DropdownButton<String>(
                      isExpanded: true,
                      value: availability,
                      items: const [
                        DropdownMenuItem(
                          value: "All",
                          child: Text("All"),
                        ),
                        DropdownMenuItem(
                          value: "In Stock",
                          child:
                              Text("In Stock"),
                        ),
                        DropdownMenuItem(
                          value: "Out of Stock",
                          child: Text(
                            "Out of Stock",
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          availability = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 30),

                    Row(
                      children: [
                        Expanded(
                          child:
                              OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _selectedBrand =
                                    "All";
                                _selectedPackSize =
                                    "All";
                                _selectedAvailability =
                                    "All";
                                _selectedPriceRange =
                                    "All";
                              });

                              Navigator.pop(
                                  context);
                            },
                            child: const Text(
                              "RESET",
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child:
                              ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedBrand =
                                    brand;
                                _selectedPackSize =
                                    packSize;
                                _selectedAvailability =
                                    availability;
                                _selectedPriceRange =
                                    priceRange;
                              });

                              Navigator.pop(
                                  context);
                            },
                            child: const Text(
                              "APPLY",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  //=========================================================
  // SORT DIALOG
  //=========================================================

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        String selectedSort =
            _selectedSort;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
  padding: const EdgeInsets.all(20),
  child: SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
                  const Text(
                    "Sort Products",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ...[
                    "Popularity",
                    "Price Low → High",
                    "Price High → Low",
                    "A–Z",
                    "Z–A",
                    "Highest Rating",
                  ].map(
                    (option) => RadioListTile(
                      title: Text(option),
                      value: option,
                      groupValue:
                          selectedSort,
                      onChanged: (value) {
                        setSheetState(() {
                          selectedSort =
                              value.toString();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _selectedSort =
                              selectedSort;
                        });

                        Navigator.pop(
                            context);
                      },
                      child: const Text(
                        "APPLY",
                      ),
                    ),
                  ),
                ],
              ),
              ),
            );
          },
        );
      },
    );
  }
}