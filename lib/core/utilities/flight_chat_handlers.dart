import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/domain/entities/paginated_flights.dart';

abstract interface class FlightChatHandlers {
  Future<PaginatedFlights> searchFlights(FlightSearchRequest request);

  Future<String> bookmarkFlight(String flightNumber);
}
