class ProductData {
  final String productName;
  final String productId;
  final String category;

  ProductData({
    required this.productName,
    required this.productId,
    required this.category,
  });

  factory ProductData.fromController({
    required String productName,
    required String productId,
    required String category,
  }) {
    return ProductData(
      productName: productName,
      productId: productId,
      category: category,
    );
  }

  Map<String, String> toMap() {
    return {
      'Product Name': productName,
      'Product ID': productId,
      'Category': category,
    };
  }
}
