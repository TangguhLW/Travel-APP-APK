import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/booking_model.dart';
import '../services/booking_service.dart';

final bookingServiceProvider = Provider((ref) => BookingService());

final bookingsProvider = FutureProvider.autoDispose<List<BookingModel>>((ref) async {
  final service = ref.read(bookingServiceProvider);
  return await service.getUserBookings();
});

final bookingDetailProvider = FutureProvider.autoDispose.family<BookingModel?, int>((ref, id) async {
  final service = ref.read(bookingServiceProvider);
  return await service.getBookingById(id);
});

final bookingStateProvider = StateNotifierProvider<BookingNotifier, BookingState>((ref) {
  return BookingNotifier(ref.read(bookingServiceProvider));
});

class BookingState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  BookingState({
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  BookingState copyWith({
    bool? isLoading,
    String? error,
    String? successMessage,
  }) {
    return BookingState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      successMessage: successMessage,
    );
  }
}

class BookingNotifier extends StateNotifier<BookingState> {
  final BookingService _service;

  BookingNotifier(this._service) : super(BookingState());

  Future<int?> createBooking(Map<String, dynamic> data) async {
    state = state.copyWith(isLoading: true, error: null);
    
    final result = await _service.createBooking(data);
    
    if (result['success']) {
      state = state.copyWith(
        isLoading: false,
        successMessage: 'Booking berhasil dibuat',
      );
      return result['booking_id'];
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result['message'],
      );
      return null;
    }
  }

  Future<bool> cancelBooking(int id) async {
    state = state.copyWith(isLoading: true, error: null);
    
    final success = await _service.cancelBooking(id);
    
    state = state.copyWith(
      isLoading: false,
      successMessage: success ? 'Booking berhasil dibatalkan' : null,
      error: success ? null : 'Gagal membatalkan booking',
    );
    
    return success;
  }
}
