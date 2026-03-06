class ProductsellerdashboardModel {
  final int id;
  final String name;
  final double price;
  final int stock;
  final String image;

  ProductsellerdashboardModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
  });

  factory ProductsellerdashboardModel.fromJson(Map<String, dynamic> json) {
    return ProductsellerdashboardModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      image: json['imagePath'] ?? "",
    );
  }
}