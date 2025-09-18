import  'package:json_annotation/json_annotation.dart';
import  'package:equatable/equatable.dart';

part 'product_model.g.dart';

@JsonSerializable()
class CategoryModel extends Equatable {
  final int id;
  final String name;
  final String slug;
  final String image;
  @JsonKey(name: 'creationAt')
  final DateTime createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);

  @override
  List<Object> get props => [id, name, slug, image, createdAt, updatedAt];
}

class ProductRating extends Equatable {
  final double rate;
  final int count;

  const ProductRating({
    required this.rate,
    required this.count,
  });

  @override
  List<Object> get props => [rate, count];
}

@JsonSerializable()
class ProductModel extends Equatable {
  final int id;
  final String title;
  final String slug;
  final double price;
  final String description;
  final CategoryModel category;
  final List<String> images;
  @JsonKey(name: 'creationAt')
  final DateTime createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;
  
  // Dummy rating since API doesn't provide it
  @JsonKey(includeFromJson: false, includeToJson: false)
  final ProductRating rating;

  const ProductModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
    ProductRating? rating,
  }) : rating = rating ?? const ProductRating(rate: 4.5, count: 42);

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  String get primaryImage => images.isNotEmpty ? images.first : '';

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  String get shortDescription {
    if (description.length <= 100) return description;
    return '${description.substring(0, 100)}...';
  }

  @override
  List<Object> get props => [
        id,
        title,
        slug,
        price,
        description,
        category,
        images,
        createdAt,
        updatedAt,
        rating,
      ];
}

@JsonSerializable()
class ReviewModel extends Equatable {
  final int id;
  final String userId;
  final String userName;
  final String userAvatar;
  final int rating;
  final String comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);

  @override
  List<Object> get props => [
        id,
        userId,
        userName,
        userAvatar,
        rating,
        comment,
        createdAt,
      ];
}

@JsonSerializable()
class ProductDetailModel extends Equatable {
  final ProductModel product;
  final List<ReviewModel> reviews;
  final List<ProductModel> relatedProducts;

  const ProductDetailModel({
    required this.product,
    required this.reviews,
    required this.relatedProducts,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailModelToJson(this);

  double get averageRating {
    if (reviews.isEmpty) return 0.0;
    final totalRating = reviews.fold<double>(
      0.0,
      (sum, review) => sum + review.rating,
    );
    return totalRating / reviews.length;
  }

  int get totalReviews => reviews.length;

  @override
  List<Object> get props => [product, reviews, relatedProducts];
}
