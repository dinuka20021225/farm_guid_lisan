class ProductModel {
  final String productId;
  final String productName;
  final String productCategory;
  final String productDescription;
  final String productImageUrl;
  final double productPrice;

  ProductModel({
    required this.productId,
    required this.productName,
    required this.productCategory,
    required this.productDescription,
    required this.productPrice,
    required this.productImageUrl,
  });

  // Convert ProductModel to a Map
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productCategory': productCategory,
      'productDescription': productDescription,
      'productImageUrl': productImageUrl,
      'productPrice': productPrice,
    };
  }

  // Create ProductModel from a Map
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: json['productId'] as String? ?? '',
      productName: json['productName'] as String? ?? '',
      productCategory: json['productCategory'] as String? ?? '',
      productDescription: json['productDescription'] as String? ?? '',
      productImageUrl: json['productImageUrl'] as String? ?? '',
      productPrice: (json['productPrice'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
