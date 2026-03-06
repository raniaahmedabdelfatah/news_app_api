class creatmaterialModel {
  final String? sellerId;
  final int? id;
  final String? imagePath;
  final String NameEn;
  final String NameAr;
  final String price;
  final String stock;
  final String category;
  final String description;

  creatmaterialModel({
    this.imagePath,
    required this.NameEn,
    required this.price,
    required this.stock,
    required this.category,
    required this.description,
    this.id,
    this.sellerId, required this.NameAr,
  });

  factory creatmaterialModel.fromJson(Map<String, dynamic> json) {
    return creatmaterialModel(
      // السيرفر قد يرسلها Id أو id، هذا السطر يعالج الحالتين
      ///////////
      ///id: (json['Id'] ?? json['id'])?.toString(),
      id: (json['Id'] ?? json['id']),
      NameEn: json['Name'] ?? json['nameEn'] ?? '',
      price: (json['Price'] ?? json['price'])?.toString() ?? '',
      stock: (json['Quantity'] ?? json['quantity'] ?? json['stock'])?.toString() ?? '',
      category: (json['CategoryId'] ?? json['categoryId'] ?? json['category'])?.toString() ?? '',
      description: json['Description'] ?? json['description'] ?? '',
      imagePath: json['ImagePath'] ?? json['image'] ?? json['imageUrl'],
      sellerId: (json['SellerId'] ?? json['sellerId'])?.toString(),
      NameAr: json['NameAr'] ?? json['nameAr'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'Id': id,
      'Name': NameEn,
      'NameAr': NameAr,
      'Price': price,
      'Quantity': stock,
      'CategoryId': category,
      'Description': description,
      if (sellerId != null) 'SellerId': sellerId,
    };
  }
}