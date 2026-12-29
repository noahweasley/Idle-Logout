import 'package:flutter/foundation.dart' show ValueChanged;
import 'package:idle_logout/idle_logout.dart';

/// Configuration parameters for [IdleLogout].
///
/// Defines session state checks, inactivity timeout behavior, and
/// the action to execute when the user is considered idle.
class Params {
  /// Creates configuration for [IdleLogout].
  Params({
    required this.isLoggedIn,
    required this.onLockedOut,
    required this.timeout,
    this.isLockedOut = _defaultIsLockedOut,
    this.onActivity,
    this.enabled = true,
    this.debug = false,
    this.ignorePointer = false,
    this.backgroundTimeout,
  });

  /// callback to notify of user activity
  final ValueChanged<IdleLogoutCommand>? onActivity;

  /// callback to check if we are locked out
  final AsyncOrBoolGetter isLockedOut;

  /// callback to check if we are logged in
  final AsyncOrBoolGetter isLoggedIn;

  /// action to be performed when we are ready to lock-out the user
  final AsyncOrVoid onLockedOut;

  /// duration after which we consider the app paused for too long,
  /// default is 30 seconds
  final Duration? backgroundTimeout;

  /// Whether idle monitoring is enabled.
  final bool enabled;

  /// timeout
  final Duration timeout;

  /// if debug mode should be enabled
  final bool debug;

  /// if pointer events should be ignored entirely
  final bool ignorePointer;
}

// no lock screen
bool _defaultIsLockedOut() => false;
