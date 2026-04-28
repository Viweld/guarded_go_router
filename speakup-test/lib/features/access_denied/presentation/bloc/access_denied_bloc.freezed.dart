// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'access_denied_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccessDeniedEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccessDeniedEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEvent()';
  }
}

/// @nodoc
class $AccessDeniedEventCopyWith<$Res> {
  $AccessDeniedEventCopyWith(AccessDeniedEvent _, $Res Function(AccessDeniedEvent) __);
}

/// Adds pattern-matching-related methods to [AccessDeniedEvent].
extension AccessDeniedEventPatterns on AccessDeniedEvent {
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
    TResult Function(_BackTapped value)? backTapped,
    TResult Function(_EffectHandled value)? effectHandled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped(_that);
      case _BackTapped() when backTapped != null:
        return backTapped(_that);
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
    required TResult Function(_BackTapped value) backTapped,
    required TResult Function(_EffectHandled value) effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped():
        return upgradeTapped(_that);
      case _BackTapped():
        return backTapped(_that);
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
    TResult? Function(_BackTapped value)? backTapped,
    TResult? Function(_EffectHandled value)? effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped(_that);
      case _BackTapped() when backTapped != null:
        return backTapped(_that);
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
    TResult Function()? backTapped,
    TResult Function()? effectHandled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped();
      case _BackTapped() when backTapped != null:
        return backTapped();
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
    required TResult Function() backTapped,
    required TResult Function() effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped():
        return upgradeTapped();
      case _BackTapped():
        return backTapped();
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
    TResult? Function()? backTapped,
    TResult? Function()? effectHandled,
  }) {
    final _that = this;
    switch (_that) {
      case _UpgradeTapped() when upgradeTapped != null:
        return upgradeTapped();
      case _BackTapped() when backTapped != null:
        return backTapped();
      case _EffectHandled() when effectHandled != null:
        return effectHandled();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpgradeTapped implements AccessDeniedEvent {
  const _UpgradeTapped();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _UpgradeTapped);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEvent.upgradeTapped()';
  }
}

/// @nodoc

class _BackTapped implements AccessDeniedEvent {
  const _BackTapped();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _BackTapped);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEvent.backTapped()';
  }
}

/// @nodoc

class _EffectHandled implements AccessDeniedEvent {
  const _EffectHandled();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _EffectHandled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEvent.effectHandled()';
  }
}

/// @nodoc
mixin _$AccessDeniedState {
  Capability get capability;
  DenialReason? get denialReason;
  AccessDeniedEffect? get effect;

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccessDeniedStateCopyWith<AccessDeniedState> get copyWith =>
      _$AccessDeniedStateCopyWithImpl<AccessDeniedState>(this as AccessDeniedState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccessDeniedState &&
            (identical(other.capability, capability) || other.capability == capability) &&
            (identical(other.denialReason, denialReason) || other.denialReason == denialReason) &&
            (identical(other.effect, effect) || other.effect == effect));
  }

  @override
  int get hashCode => Object.hash(runtimeType, capability, denialReason, effect);

  @override
  String toString() {
    return 'AccessDeniedState(capability: $capability, denialReason: $denialReason, effect: $effect)';
  }
}

/// @nodoc
abstract mixin class $AccessDeniedStateCopyWith<$Res> {
  factory $AccessDeniedStateCopyWith(
          AccessDeniedState value, $Res Function(AccessDeniedState) _then) =
      _$AccessDeniedStateCopyWithImpl;
  @useResult
  $Res call({Capability capability, DenialReason? denialReason, AccessDeniedEffect? effect});

  $AccessDeniedEffectCopyWith<$Res>? get effect;
}

/// @nodoc
class _$AccessDeniedStateCopyWithImpl<$Res> implements $AccessDeniedStateCopyWith<$Res> {
  _$AccessDeniedStateCopyWithImpl(this._self, this._then);

  final AccessDeniedState _self;
  final $Res Function(AccessDeniedState) _then;

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? capability = null,
    Object? denialReason = freezed,
    Object? effect = freezed,
  }) {
    return _then(_self.copyWith(
      capability: null == capability
          ? _self.capability
          : capability // ignore: cast_nullable_to_non_nullable
              as Capability,
      denialReason: freezed == denialReason
          ? _self.denialReason
          : denialReason // ignore: cast_nullable_to_non_nullable
              as DenialReason?,
      effect: freezed == effect
          ? _self.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as AccessDeniedEffect?,
    ));
  }

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccessDeniedEffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
      return null;
    }

    return $AccessDeniedEffectCopyWith<$Res>(_self.effect!, (value) {
      return _then(_self.copyWith(effect: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AccessDeniedState].
extension AccessDeniedStatePatterns on AccessDeniedState {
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
    TResult Function(_AccessDeniedState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState() when $default != null:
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
    TResult Function(_AccessDeniedState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState():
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
    TResult? Function(_AccessDeniedState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState() when $default != null:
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
    TResult Function(Capability capability, DenialReason? denialReason, AccessDeniedEffect? effect)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState() when $default != null:
        return $default(_that.capability, _that.denialReason, _that.effect);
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
    TResult Function(Capability capability, DenialReason? denialReason, AccessDeniedEffect? effect)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState():
        return $default(_that.capability, _that.denialReason, _that.effect);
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
    TResult? Function(
            Capability capability, DenialReason? denialReason, AccessDeniedEffect? effect)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessDeniedState() when $default != null:
        return $default(_that.capability, _that.denialReason, _that.effect);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AccessDeniedState implements AccessDeniedState {
  const _AccessDeniedState({required this.capability, required this.denialReason, this.effect});

  @override
  final Capability capability;
  @override
  final DenialReason? denialReason;
  @override
  final AccessDeniedEffect? effect;

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AccessDeniedStateCopyWith<_AccessDeniedState> get copyWith =>
      __$AccessDeniedStateCopyWithImpl<_AccessDeniedState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AccessDeniedState &&
            (identical(other.capability, capability) || other.capability == capability) &&
            (identical(other.denialReason, denialReason) || other.denialReason == denialReason) &&
            (identical(other.effect, effect) || other.effect == effect));
  }

  @override
  int get hashCode => Object.hash(runtimeType, capability, denialReason, effect);

  @override
  String toString() {
    return 'AccessDeniedState(capability: $capability, denialReason: $denialReason, effect: $effect)';
  }
}

/// @nodoc
abstract mixin class _$AccessDeniedStateCopyWith<$Res> implements $AccessDeniedStateCopyWith<$Res> {
  factory _$AccessDeniedStateCopyWith(
          _AccessDeniedState value, $Res Function(_AccessDeniedState) _then) =
      __$AccessDeniedStateCopyWithImpl;
  @override
  @useResult
  $Res call({Capability capability, DenialReason? denialReason, AccessDeniedEffect? effect});

  @override
  $AccessDeniedEffectCopyWith<$Res>? get effect;
}

/// @nodoc
class __$AccessDeniedStateCopyWithImpl<$Res> implements _$AccessDeniedStateCopyWith<$Res> {
  __$AccessDeniedStateCopyWithImpl(this._self, this._then);

  final _AccessDeniedState _self;
  final $Res Function(_AccessDeniedState) _then;

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? capability = null,
    Object? denialReason = freezed,
    Object? effect = freezed,
  }) {
    return _then(_AccessDeniedState(
      capability: null == capability
          ? _self.capability
          : capability // ignore: cast_nullable_to_non_nullable
              as Capability,
      denialReason: freezed == denialReason
          ? _self.denialReason
          : denialReason // ignore: cast_nullable_to_non_nullable
              as DenialReason?,
      effect: freezed == effect
          ? _self.effect
          : effect // ignore: cast_nullable_to_non_nullable
              as AccessDeniedEffect?,
    ));
  }

  /// Create a copy of AccessDeniedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccessDeniedEffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
      return null;
    }

    return $AccessDeniedEffectCopyWith<$Res>(_self.effect!, (value) {
      return _then(_self.copyWith(effect: value));
    });
  }
}

/// @nodoc
mixin _$AccessDeniedEffect {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccessDeniedEffect);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEffect()';
  }
}

/// @nodoc
class $AccessDeniedEffectCopyWith<$Res> {
  $AccessDeniedEffectCopyWith(AccessDeniedEffect _, $Res Function(AccessDeniedEffect) __);
}

/// Adds pattern-matching-related methods to [AccessDeniedEffect].
extension AccessDeniedEffectPatterns on AccessDeniedEffect {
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
    TResult Function(_OpenUpgrade value)? openUpgrade,
    TResult Function(_PopBack value)? popBack,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade() when openUpgrade != null:
        return openUpgrade(_that);
      case _PopBack() when popBack != null:
        return popBack(_that);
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
    required TResult Function(_OpenUpgrade value) openUpgrade,
    required TResult Function(_PopBack value) popBack,
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade():
        return openUpgrade(_that);
      case _PopBack():
        return popBack(_that);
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
    TResult? Function(_OpenUpgrade value)? openUpgrade,
    TResult? Function(_PopBack value)? popBack,
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade() when openUpgrade != null:
        return openUpgrade(_that);
      case _PopBack() when popBack != null:
        return popBack(_that);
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
    TResult Function()? openUpgrade,
    TResult Function()? popBack,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade() when openUpgrade != null:
        return openUpgrade();
      case _PopBack() when popBack != null:
        return popBack();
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
    required TResult Function() openUpgrade,
    required TResult Function() popBack,
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade():
        return openUpgrade();
      case _PopBack():
        return popBack();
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
    TResult? Function()? openUpgrade,
    TResult? Function()? popBack,
  }) {
    final _that = this;
    switch (_that) {
      case _OpenUpgrade() when openUpgrade != null:
        return openUpgrade();
      case _PopBack() when popBack != null:
        return popBack();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OpenUpgrade implements AccessDeniedEffect {
  const _OpenUpgrade();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _OpenUpgrade);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEffect.openUpgrade()';
  }
}

/// @nodoc

class _PopBack implements AccessDeniedEffect {
  const _PopBack();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _PopBack);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccessDeniedEffect.popBack()';
  }
}

// dart format on
