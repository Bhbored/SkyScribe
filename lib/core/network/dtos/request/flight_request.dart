import 'package:freezed_annotation/freezed_annotation.dart';

part 'flight_request.freezed.dart';
part 'flight_request.g.dart';

@freezed
sealed class FlightSearchRequest with _$FlightSearchRequest {
  const factory FlightSearchRequest({
    String? depIata,
    String? arrIata,
    String? flightDate,
    String? airlineIata,
    double? priceMin,
    double? priceMax,
    @Default(5) int limit,
  }) = _FlightSearchRequest;

  const FlightSearchRequest._();

  factory FlightSearchRequest.route({
    required String from,
    required String to,
    String? date,
    int limit = 10,
  }) {
    return FlightSearchRequest(
      depIata: from,
      arrIata: to,
      flightDate: date,
      limit: limit,
    );
  }

  bool get hasCriteria => [
        depIata,
        arrIata,
        flightDate,
        airlineIata,
      ].any((value) => value != null && value.isNotEmpty);

  bool get hasRequiredFields =>
      _hasValue(depIata) && _hasValue(arrIata) && _hasValue(flightDate);

  List<String> get missingRequiredFields => [
        if (!_hasValue(depIata)) 'departure',
        if (!_hasValue(arrIata)) 'arrival',
        if (!_hasValue(flightDate)) 'travel date',
      ];

  FlightSearchRequest merge(FlightSearchRequest other) {
    return FlightSearchRequest(
      depIata: other.depIata ?? depIata,
      arrIata: other.arrIata ?? arrIata,
      flightDate: other.flightDate ?? flightDate,
      airlineIata: other.airlineIata ?? airlineIata,
      priceMin: other.priceMin ?? priceMin,
      priceMax: other.priceMax ?? priceMax,
      limit: other.limit,
    );
  }

  bool _hasValue(String? value) => value != null && value.trim().isNotEmpty;

  String toSearchPrompt({
    List<String> excludeFlightNumbers = const [],
  }) {
    final parts = <String>['Search the web for commercial flight options'];

    if (depIata != null && depIata!.isNotEmpty) {
      parts.add('departing from ${depIata!.toUpperCase()}');
    }
    if (arrIata != null && arrIata!.isNotEmpty) {
      parts.add('arriving at ${arrIata!.toUpperCase()}');
    }
    if (flightDate != null && flightDate!.isNotEmpty) {
      parts.add('on $flightDate');
    }
    if (airlineIata != null && airlineIata!.isNotEmpty) {
      parts.add('on airline ${airlineIata!.toUpperCase()}');
    }

    final priceFilter = _pricePrompt();
    if (priceFilter != null) {
      parts.add(priceFilter);
    }

    parts.add('Return up to $limit distinct options with realistic fares.');
    if (excludeFlightNumbers.isNotEmpty) {
      parts.add(
        'Do not repeat these flights: ${excludeFlightNumbers.join(', ')}.',
      );
    }

    return '${parts.join(' ')}.';
  }

  String? _pricePrompt() {
    if (priceMin != null && priceMax != null) {
      return 'with fares between USD ${priceMin!.toStringAsFixed(0)} '
          'and USD ${priceMax!.toStringAsFixed(0)}';
    }
    if (priceMin != null) {
      return 'with fares from USD ${priceMin!.toStringAsFixed(0)}';
    }
    if (priceMax != null) {
      return 'with fares up to USD ${priceMax!.toStringAsFixed(0)}';
    }
    return null;
  }

  factory FlightSearchRequest.fromJson(Map<String, dynamic> json) =>
      _$FlightSearchRequestFromJson(json);
}
