// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_chat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FlightChat)
final flightChatProvider = FlightChatProvider._();

final class FlightChatProvider
    extends $NotifierProvider<FlightChat, FlightChatState> {
  FlightChatProvider._()
    : super(
        from: null,
        argument: null,
        retry: retry,
        name: r'flightChatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flightChatHash();

  @$internal
  @override
  FlightChat create() => FlightChat();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlightChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlightChatState>(value),
    );
  }
}

String _$flightChatHash() => r'4bd87c9758e42125fb02c5e00cd05571f301262b';

abstract class _$FlightChat extends $Notifier<FlightChatState> {
  FlightChatState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FlightChatState, FlightChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FlightChatState, FlightChatState>,
              FlightChatState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
