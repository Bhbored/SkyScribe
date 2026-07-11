// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'openai_flight_chat_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(openAiFlightChatService)
final openAiFlightChatServiceProvider = OpenAiFlightChatServiceProvider._();

final class OpenAiFlightChatServiceProvider
    extends
        $FunctionalProvider<
          OpenAiFlightChatService,
          OpenAiFlightChatService,
          OpenAiFlightChatService
        >
    with $Provider<OpenAiFlightChatService> {
  OpenAiFlightChatServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: retry,
        name: r'openAiFlightChatServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openAiFlightChatServiceHash();

  @$internal
  @override
  $ProviderElement<OpenAiFlightChatService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OpenAiFlightChatService create(Ref ref) {
    return openAiFlightChatService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenAiFlightChatService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenAiFlightChatService>(value),
    );
  }
}

String _$openAiFlightChatServiceHash() =>
    r'459d58694a59c6fc9160c3e223863c5c5b6a6bc7';
