import 'package:intl/intl.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/domain/entities/flight_filter.dart';

extension FlightFilterX on FlightFilter {
  FlightSearchRequest toSearchRequest({int limit = 10}) {
    return FlightSearchRequest(
      depIata: fromCode,
      arrIata: toCode,
      flightDate: departureDate != null
          ? DateFormat('yyyy-MM-dd').format(departureDate!)
          : null,
      limit: limit,
    );
  }
}
