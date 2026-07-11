// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_flight_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchFlight)
final searchFlightProvider = SearchFlightProvider._();

final class SearchFlightProvider
    extends $AsyncNotifierProvider<SearchFlight, PaginatedFlights> {
  SearchFlightProvider._()
    : super(
        from: null,
        argument: null,
        retry: retry,
        name: r'searchFlightProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchFlightHash();

  @$internal
  @override
  SearchFlight create() => SearchFlight();
}

String _$searchFlightHash() => r'e08ac6735d7c93c2c78ea79db4e44773ce57d26c';

abstract class _$SearchFlight extends $AsyncNotifier<PaginatedFlights> {
  FutureOr<PaginatedFlights> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PaginatedFlights>, PaginatedFlights>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PaginatedFlights>, PaginatedFlights>,
              AsyncValue<PaginatedFlights>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
