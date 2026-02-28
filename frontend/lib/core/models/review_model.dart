class ReviewModel {
  final int id;
  final int userId;
  final int? destinationId;
  final int? hotelId;
  final int bookingId;
  final int rating;
  final String? comment;
  final String? userName;
  final String? userPhoto;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.userId,
    this.destinationId,
    this.hotelId,
    required this.bookingId,
    required this.rating,
    this.comment,
    this.userName,
    this.userPhoto,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      destinationId: json['destination_id'] as int?,
      hotelId: json['hotel_id'] as int?,
      bookingId: json['booking_id'] as int,
      rating: json['rating'] as int,
      comment: json['comment'] as String?,
      userName: json['user_name'] as String?,
      userPhoto: json['user_photo'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
