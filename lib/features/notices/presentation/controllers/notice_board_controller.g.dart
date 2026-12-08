// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All notice-board behaviour lives here. The screen only renders the state
/// and calls these methods.
///
/// Saves are optimistic: the UI changes first, then the API is called. If the
/// save fails, exactly that change is undone and a [NoticeBoardEvent] asks
/// the screen to show a snackbar with Retry.

@ProviderFor(NoticeBoardController)
final noticeBoardControllerProvider = NoticeBoardControllerProvider._();

/// All notice-board behaviour lives here. The screen only renders the state
/// and calls these methods.
///
/// Saves are optimistic: the UI changes first, then the API is called. If the
/// save fails, exactly that change is undone and a [NoticeBoardEvent] asks
/// the screen to show a snackbar with Retry.
final class NoticeBoardControllerProvider
    extends $AsyncNotifierProvider<NoticeBoardController, NoticeBoardState> {
  /// All notice-board behaviour lives here. The screen only renders the state
  /// and calls these methods.
  ///
  /// Saves are optimistic: the UI changes first, then the API is called. If the
  /// save fails, exactly that change is undone and a [NoticeBoardEvent] asks
  /// the screen to show a snackbar with Retry.
  NoticeBoardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardControllerHash();

  @$internal
  @override
  NoticeBoardController create() => NoticeBoardController();
}

String _$noticeBoardControllerHash() =>
    r'1e06d547bc5e1f02c424ad1c0e82d54565299c1c';

/// All notice-board behaviour lives here. The screen only renders the state
/// and calls these methods.
///
/// Saves are optimistic: the UI changes first, then the API is called. If the
/// save fails, exactly that change is undone and a [NoticeBoardEvent] asks
/// the screen to show a snackbar with Retry.

abstract class _$NoticeBoardController
    extends $AsyncNotifier<NoticeBoardState> {
  FutureOr<NoticeBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticeBoardState>, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoardState>, NoticeBoardState>,
              AsyncValue<NoticeBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
