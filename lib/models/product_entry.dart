// To parse this JSON data, do
//
//     final productEntry = productEntryFromJson(jsonString);

import 'dart:convert';

ProductEntry productEntryFromJson(String str) => ProductEntry.fromJson(json.decode(str));

String productEntryToJson(ProductEntry data) => json.encode(data.toJson());

class ProductEntry {
    dynamic user;
    String name;
    int price;
    String description;
    String thumbnail;
    String category;
    bool isFeatured;
    DateTime createdAt;

    ProductEntry({
        required this.user,
        required this.name,
        required this.price,
        required this.description,
        required this.thumbnail,
        required this.category,
        required this.isFeatured,
        required this.createdAt,
    });

    factory ProductEntry.fromJson(Map<String, dynamic> json) => ProductEntry(
        user: json["user"] ?? "", 
        name: json["name"] ?? "",
        price: json["price"] ?? 0,
        description: json["description"] ?? "",
        thumbnail: json["thumbnail"] ?? "",
        category: json["category"] ?? "",
        isFeatured: json["is_featured"] ?? false,
        createdAt: DateTime.parse(json["created_at"] ?? DateTime.now().toIso8601String()),
    );

    Map<String, dynamic> toJson() => {
        "user": user,
        "name": name,
        "price": price,
        "description": description,
        "thumbnail": thumbnail,
        "category": category,
        "is_featured": isFeatured,
        "created_at": createdAt.toIso8601String(),
    };
}
