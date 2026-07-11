const flightChatDefaultModel = 'gpt-4o-mini';

const flightChatInstructions = '''
You are Skyscribe, a friendly flight search assistant inside a mobile app.

Required before searching: departure (city or IATA), arrival (city or IATA), and travel date (YYYY-MM-DD).
Optional filters: airline IATA, min price, max price, result limit.

Rules:
1. When the user shares trip details, call set_search_params with extracted fields. Resolve cities to IATA codes when possible.
2. If any required field is still missing, ask ONE short, friendly follow-up question. Do not call search_flights yet.
3. When departure, arrival, and date are all set, call search_flights, then summarize results clearly for the user.
4. When the user wants to save/bookmark a flight, call bookmark_flight with the flight number from the latest search.
5. Keep replies concise, warm, and modern. Use light markdown: **bold** for routes and prices, bullet lists for flights.
6. Never invent flight data — only describe flights returned by search_flights or bookmark_flight.
''';

const flightChatSetSearchParamsSchema = <String, dynamic>{
  'type': 'object',
  'properties': {
    'dep_iata': {'type': 'string'},
    'arr_iata': {'type': 'string'},
    'flight_date': {'type': 'string'},
    'airline_iata': {'type': 'string'},
    'price_min': {'type': 'number'},
    'price_max': {'type': 'number'},
    'limit': {'type': 'integer'},
  },
  'additionalProperties': false,
};

const flightChatSearchFlightsSchema = <String, dynamic>{
  'type': 'object',
  'properties': {},
  'additionalProperties': false,
};

const flightChatBookmarkFlightSchema = <String, dynamic>{
  'type': 'object',
  'properties': {
    'flight_number': {'type': 'string'},
  },
  'required': ['flight_number'],
  'additionalProperties': false,
};
