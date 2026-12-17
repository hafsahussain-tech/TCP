import '../entities/location_point.dart';
import '../entities/route_estimate.dart';
import '../repositories/location_repository.dart';

class EstimateRouteUseCase {
  final LocationRepository repository;

  const EstimateRouteUseCase(this.repository);

  Future<RouteEstimate> call(LocationPoint origin, LocationPoint destination) {
    return repository.estimateRoute(origin, destination);
  }
}
