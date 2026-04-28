// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upgrade_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpgradeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is UpgradeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UpgradeEvent()';
  }
}

/// @nodoc
class $UpgradeEventCopyWith<$Res> {
  $UpgradeEventCopyWith(UpgradeEvent _, $Res Function(UpgradeEvent) __);
}

/// Adds pattern-matching-related methods to [UpgradeEvent].
extension UpgradeEventPatterns on UpgradeEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpgradeTapped value)? upgradeTapped,
    TResult Function(_EffectHandled value)? effectHandled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped(_that);
      case _EffectHandled() when effectHandled != null:
        return effectHandled(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpgradeTapped value) upgradeTapped,
    required TResult Function(_EffectHandled value) effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped():
        return upgradeTapped(_that);
      case _EffectHandled():
        return effectHandled(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpgradeTapped value)? upgradeTapped,
    TResult? Function(_EffectHandled value)? effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped(_that);
      case _EffectHandled() when effectHandled != null:
        return effectHandled(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? upgradeTapped,
    TResult Function()? effectHandled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped();
      case _EffectHandled() when effectHandled != null:
        return effectHandled();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() upgradeTapped,
    required TResult Function() effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped():
        return upgradeTapped();
      case _EffectHandled():
        return effectHandled();
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? upgradeTapped,
    TResult? Function()? effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped();
      case _EffectHandled() when effectHandled != null:
        return effectHandled();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpgradeTapped implements UpgradeEvent {
  const _UpgradeTapped();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _UpgradeTapped);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UpgradeEvent.upgradeTapped()';
  }
}

/// @nodoc

class _EffectHandled implements UpgradeEvent {
  const _EffectHandled();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _EffectHandled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UpgradeEvent.effectHandled()';
  }
}

/// @nodoc
mixin _$UpgradeState {
  AccessLevel get currentLevel;
  bool get isLoading;
  UpgradeEffect? get effect;

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpgradeStateCopyWith<UpgradeState> get copyWith =>
      _$UpgradeStateCopyWithImpl<UpgradeState>(this as UpgradeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpgradeState &&
            (identical(other.currentLevel, currentLevel) || other.currentLevel == currentLevel) &&
            (identical(other.isLoading, isLoading) || other.isLoading == isLoading) &&
            (identical(other.effect, effect) || other.effect == effect));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentLevel, isLoading, effect);

  @override
  String toString() {
    return 'UpgradeState(currentLevel: $currentLevel, isLoading: $isLoading, effect: $effect)';
  }
}

/// @nodoc
abstract mixin class $UpgradeStateCopyWith<$Res> {
  factory $UpgradeStateCopyWith(UpgradeState value, $Res Function(UpgradeState) _then) =
      _$UpgradeStateCopyWithImpl;
  @useResult
  $Res call({AccessLevel currentLevel, bool isLoading, UpgradeEffect? effect});

  $UpgradeEffectCopyWith<$Res>? get effect;
}

/// @nodoc
class _$UpgradeStateCopyWithImpl<$Res> implements $UpgradeStateCopyWith<$Res> {
  _$UpgradeStateCopyWithImpl(this._self, this._then);

  final UpgradeState _self;
  final $Res Function(UpgradeState) _then;

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentLevel = null,
    Object? isLoading = null,
    Object? effect = freezed,
  }) {
    return _then(_self.copyWith(
      currentLevel: null == currentLevel
          ? _self.currentLevel
          : currentLevel // ignore: cast_nullable_to_non_nullable
              as AccessLevel,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      effect: freezed == effect
          ? _self.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as UpgradeEffect?,
    ));
  }

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpgradeEffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
      return null;
    }

    return $UpgradeEffectCopyWith<$Res>(_self.effect!, (value) {
      return _then(_self.copyWith(effect: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UpgradeState].
extension UpgradeStatePatterns on UpgradeState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UpgradeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UpgradeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpgradeState():
        return $default(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UpgradeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpgradeState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(AccessLevel currentLevel, bool isLoading, UpgradeEffect? effect)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeState() when $default != null:
        return $default(_that.currentLevel, _that.isLoading, _that.effect);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(AccessLevel currentLevel, bool isLoading, UpgradeEffect? effect) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpgradeState():
        return $default(_that.currentLevel, _that.isLoading, _that.effect);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(AccessLevel currentLevel, bool isLoading, UpgradeEffect? effect)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpgradeState() when $default != null:
        return $default(_that.currentLevel, _that.isLoading, _that.effect);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpgradeState implements UpgradeState {
  const _UpgradeState({required this.currentLevel, required this.isLoading, this.effect});

  @override
  final AccessLevel currentLevel;
  @override
  final bool isLoading;
  @override
  final UpgradeEffect? effect;

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpgradeStateCopyWith<_UpgradeState> get copyWith =>
      __$UpgradeStateCopyWithImpl<_UpgradeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpgradeState &&
            (identical(other.currentLevel, currentLevel) || other.currentLevel == currentLevel) &&
            (identical(other.isLoading, isLoading) || other.isLoading == isLoading) &&
            (identical(other.effect, effect) || other.effect == effect));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentLevel, isLoading, effect);

  @override
  String toString() {
    return 'UpgradeState(currentLevel: $currentLevel, isLoading: $isLoading, effect: $effect)';
  }
}

/// @nodoc
abstract mixin class _$UpgradeStateCopyWith<$Res> implements $UpgradeStateCopyWith<$Res> {
  factory _$UpgradeStateCopyWith(_UpgradeState value, $Res Function(_UpgradeState) _then) =
      __$UpgradeStateCopyWithImpl;
  @override
  @useResult
  $Res call({AccessLevel currentLevel, bool isLoading, UpgradeEffect? effect});

  @override
  $UpgradeEffectCopyWith<$Res>? get effect;
}

/// @nodoc
class __$UpgradeStateCopyWithImpl<$Res> implements _$UpgradeStateCopyWith<$Res> {
  __$UpgradeStateCopyWithImpl(this._self, this._then);

  final _UpgradeState _self;
  final $Res Function(_UpgradeState) _then;

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentLevel = null,
    Object? isLoading = null,
    Object? effect = freezed,
  }) {
    return _then(_UpgradeState(
      currentLevel: null == currentLevel
          ? _self.currentLevel
          : currentLevel // ignore: cast_nullable_to_non_nullable
              as AccessLevel,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      effect: freezed == effect
          ? _self.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as UpgradeEffect?,
    ));
  }

  /// Create a copy of UpgradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpgradeEffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
      return null;
    }

    return $UpgradeEffectCopyWith<$Res>(_self.effect!, (value) {
      return _then(_self.copyWith(effect: value));
    });
  }
}

/// @nodoc
mixin _$UpgradeEffect {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is UpgradeEffect);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UpgradeEffect()';
  }
}

/// @nodoc
class $UpgradeEffectCopyWith<$Res> {
  $UpgradeEffectCopyWith(UpgradeEffect _, $Res Function(UpgradeEffect) __);
}

/// Adds pattern-matching-related methods to [UpgradeEffect].
extension UpgradeEffectPatterns on UpgradeEffect {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Completed() when completed != null:
        return completed(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Completed value) completed,
  }) {
    final _that = this;
    switch (_that) {
      case _Completed():
        return completed(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Completed value)? completed,
  }) {
    final _that = this;
    switch (_that) {
      case _Completed() when completed != null:
        return completed(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? completed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Completed() when completed != null:
        return completed();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() completed,
  }) {
    final _that = this;
    switch (_that) {
      case _Completed():
        return completed();
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? completed,
  }) {
    final _that = this;
    switch (_that) {
      case _Completed() when completed != null:
        return completed();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Completed implements UpgradeEffect {
  const _Completed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _Completed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UpgradeEffect.completed()';
  }
}

// dart format on
