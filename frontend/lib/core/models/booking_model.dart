class BookingModel {
  final int id;
  final int userId;
  final int destinationId;
  final int? hotelId;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int guests;
  final double totalPrice;
  final String status;
  final String? destinationName;
  final String? destinationImage;
  final String? hotelName;
  final String? paymentStatus;
  final String? paymentMethod;

  BookingModel({
    required this.id,
    required this.userId,
    required this.destinationId,
    this.hotelId,
    required this.checkInDate,
    required this.checkOutDate,
    required this.guests,
    required this.totalPrice,
    required this.status,
    this.destinationName,
    this.destinationImage,
    this.hotelName,
    this.paymentStatus,
    this.paymentMethod,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      destinationId: json['destination_id'] as int,
      hotelId: json['hotel_id'] as int?,
      checkInDate: DateTime.parse(json['check_in_date'] as String),
      checkOutDate: DateTime.parse(json['check_out_date'] as String),
      guests: json['guests'] as int,
      totalPrice: double.parse(json['total_price'].toString()),
      status: json['status'] as String,
      destinationName: json['destination_name'] as String?,
      destinationImage: json['destination_image'] as String?,
      hotelName: json['hotel_name'] as String?,
      paymentStatus: json['payment_status'] as String?,
      paymentMethod: json['payment_method'] as String?,
    );
  }

  int get nights {
    return checkOutDate.difference(checkInDate).inDays;
  }
}
