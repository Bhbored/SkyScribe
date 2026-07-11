// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'openai_flight_search_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(openAiFlightSearchService)
final openAiFlightSearchServiceProvider = OpenAiFlightSearchServiceProvider._();

final class OpenAiFlightSearchServiceProvider
    extends
        $FunctionalProvider<
          OpenAiFlightSearchService,
          OpenAiFlightSearchService,
          OpenAiFlightSearchService
        >
    with $Provider<OpenAiFlightSearchService> {
  OpenAiFlightSearchServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: retry,
        name: r'openAiFlightSearchServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openAiFlightSearchServiceHash();

  @$internal
  @override
  $ProviderElement<OpenAiFlightSearchService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OpenAiFlightSearchService create(Ref ref) {
    return openAiFlightSearchService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenAiFlightSearchService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenAiFlightSearchService>(value),
    );
  }
}

String _$openAiFlightSearchServiceHash() =>
    r'79849ff7e25751c0457204058dc0e2a90de2ca8c';
