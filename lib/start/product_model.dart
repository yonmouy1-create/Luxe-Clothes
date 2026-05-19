import 'dart:convert';

List<ProductModel> productModelFromJson(String str) {
  final decoded = json.decode(str);

  final List products = decoded is List
      ? decoded
      : decoded["products"] ?? [];

  return products
      .map((x) => ProductModel.fromJson(x as Map<String, dynamic>))
      .toList();
}

String productModelToJson(List<ProductModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductModel {
  int id;
  String title;
  String slug;
  num price;
  String description;
  Category category;
  List<String> images;
  String creationAt;
  String updatedAt;
  bool inStock;

  ProductModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.creationAt,
    required this.updatedAt,
    this.inStock = true,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "No Title",
        slug: json["slug"] ?? "",
        price: json["price"] ?? 0,
        description: json["description"] ?? "",
        category: json["category"] is Map<String, dynamic>
    ? Category.fromJson(json["category"])
    : Category(
        id: 0,
        name: json["category"]?.toString() ?? "",
        slug: "",
        image: "",
      ),

        images: json["image"] != null
            ? [json["image"].toString()]
            : [],

        creationAt: json["creationAt"] ?? "",
                updatedAt: json["updatedAt"] ?? "",
        inStock: json["in_stock"] ?? true,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "price": price,
        "description": description,
        "category": category.toJson(),
        "images": List<dynamic>.from(images.map((x) => x)),
        "creationAt": creationAt,
        "updatedAt": updatedAt,
        "in_stock": inStock,
      };
}

class Category {
  int id;
  String name;
  String slug;
  String image;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        slug: json["slug"] ?? "",
        image: json["image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "image": image,
      };
}