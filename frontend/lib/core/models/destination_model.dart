class DestinationModel {
  final int id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final double price;
  final double? latitude;
  final double? longitude;
  final String? facilities;
  final double avgRating;
  final int reviewCount;

  DestinationModel({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.price,
    this.latitude,
    this.longitude,
    this.facilities,
    this.avgRating = 0.0,
    this.reviewCount = 0,
  });

  factory DestinationModel.fromJson(Map<String, dynamic> json) {
    return DestinationModel(
      id: json['id'] as int,
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String? ?? '',
      imageUrl: json['image_url'] as String,
      price: double.parse(json['price'].toString()),
      latitude: json['latitude'] != null ? double.parse(json['latitude'].toString()) : null,
      longitude: json['longitude'] != null ? double.parse(json['longitude'].toString()) : null,
      facilities: json['facilities'] as String?,
      avgRating: json['avg_rating'] != null ? double.parse(json['avg_rating'].toString()) : 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
    );
  }
}
