class ProductModel {
  final int id;
  final String title;
  final String description; 
  final double price;
  final double discountPercentage;
  final double rating;
  final String thumbnail;
  final List<String> images; 

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? "No description available",
      price: (json['price'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      images: json['images'] != null ? List<String>.from(json['images']) : [],
    );
  }

  double get oldPrice {
    return price / (1 - (discountPercentage / 100));
  }
}
