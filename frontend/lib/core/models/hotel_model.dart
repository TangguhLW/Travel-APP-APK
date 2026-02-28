class HotelModel {
  final int id;
  final int destinationId;
  final String name;
  final String? address;
  final String? description;
  final String imageUrl;
  final double pricePerNight;
  final String? facilities;
  final double avgRating;
  final int reviewCount;
  final List<RoomModel>? rooms;

  HotelModel({
    required this.id,
    required this.destinationId,
    required this.name,
    this.address,
    this.description,
    required this.imageUrl,
    required this.pricePerNight,
    this.facilities,
    this.avgRating = 0.0,
    this.reviewCount = 0,
    this.rooms,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      id: json['id'] as int,
      destinationId: json['destination_id'] as int,
      name: json['name'] as String,
      address: json['address'] as String?,
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String,
      pricePerNight: double.parse(json['price_per_night'].toString()),
      facilities: json['facilities'] as String?,
      avgRating: json['avg_rating'] != null ? double.parse(json['avg_rating'].toString()) : 0.0,
      reviewCount: json['review_count'] as int? ?? 0,
      rooms: json['rooms'] != null
          ? (json['rooms'] as List).map((r) => RoomModel.fromJson(r)).toList()
          : null,
    );
  }
}

class RoomModel {
  final int id;
  final int hotelId;
  final String name;
  final String type;
  final int capacity;
  final double pricePerNight;
  final String? description;
  final String? imageUrl;

  RoomModel({
    required this.id,
    required this.hotelId,
    required this.name,
    required this.type,
    required this.capacity,
    required this.pricePerNight,
    this.description,
    this.imageUrl,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as int,
      hotelId: json['hotel_id'] as int,
      name: json['name'] as String,
      type: json['type'] as String,
      capacity: json['capacity'] as int,
      pricePerNight: double.parse(json['price_per_night'].toString()),
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String?,
    );
  }
}
