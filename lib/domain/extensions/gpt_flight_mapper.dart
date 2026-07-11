import 'package:skyscribe/core/enums/enums.dart';
import 'package:skyscribe/core/network/dtos/response/gpt/gpt_flight_search_response.dart';
import 'package:skyscribe/domain/entities/entities.dart';

extension GptFlightDtoMapper on GptFlightDto {
  Flight toFlightEntity() {
    return Flight(
      id: '${flightNumber.toUpperCase()}-${departureAt.hashCode}',
      airline: airline,
      flightNumber: flightNumber,
      fromCode: fromCode.toUpperCase(),
      fromCity: fromCity ?? fromCode.toUpperCase(),
      toCode: toCode.toUpperCase(),
      toCity: toCity ?? toCode.toUpperCase(),
      departureDate: _parseDateTime(departureAt),
      arrivalDate: _parseDateTime(arrivalAt),
      price: price,
      currency: currency,
      stops: stops,
      cabin: _mapCabin(cabin),
      status: FlightStatus.onTime,
      isBookmarked: false,
    );
  }

  DateTime _parseDateTime(String value) {
    return DateTime.tryParse(value) ?? DateTime.now();
  }

  CabinClass _mapCabin(String value) {
    return switch (value.toLowerCase()) {
      'premium' || 'premium economy' => CabinClass.premium,
      'business' => CabinClass.business,
      'first' => CabinClass.first,
      _ => CabinClass.economy,
    };
  }
}

extension GptFlightSearchResponseMapper on GptFlightSearchResponse {
  List<Flight> toFlightEntities() {
    return flights.map((flight) => flight.toFlightEntity()).toList();
  }
}
