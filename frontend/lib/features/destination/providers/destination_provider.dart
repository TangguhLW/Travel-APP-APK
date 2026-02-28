import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/destination_model.dart';
import '../services/destination_service.dart';

final destinationServiceProvider = Provider((ref) => DestinationService());

final destinationsProvider = FutureProvider.autoDispose.family<List<DestinationModel>, Map<String, dynamic>>((ref, params) async {
  final service = ref.read(destinationServiceProvider);
  return await service.getDestinations(params);
});

final destinationDetailProvider = FutureProvider.autoDispose.family<DestinationModel?, int>((ref, id) async {
  final service = ref.read(destinationServiceProvider);
  return await service.getDestinationById(id);
});

final searchQueryProvider = StateProvider<String>((ref) => '');
final minPriceProvider = StateProvider<double?>((ref) => null);
final maxPriceProvider = StateProvider<double?>((ref) => null);
final minRatingProvider = StateProvider<double?>((ref) => null);
