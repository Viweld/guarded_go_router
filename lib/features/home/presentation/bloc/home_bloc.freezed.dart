// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is HomeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent()';
  }
}

/// @nodoc
class $HomeEventCopyWith<$Res> {
  $HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}

/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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
    TResult Function(_ProfileUpdated value)? profileUpdated,
    TResult Function(_SelectProfile value)? selectProfile,
    TResult Function(_ChangeAccessLevel value)? changeAccessLevel,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated() when profileUpdated != null:
        return profileUpdated(_that);
      case _SelectProfile() when selectProfile != null:
        return selectProfile(_that);
      case _ChangeAccessLevel() when changeAccessLevel != null:
        return changeAccessLevel(_that);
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
    required TResult Function(_ProfileUpdated value) profileUpdated,
    required TResult Function(_SelectProfile value) selectProfile,
    required TResult Function(_ChangeAccessLevel value) changeAccessLevel,
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated():
        return profileUpdated(_that);
      case _SelectProfile():
        return selectProfile(_that);
      case _ChangeAccessLevel():
        return changeAccessLevel(_that);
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
    TResult? Function(_ProfileUpdated value)? profileUpdated,
    TResult? Function(_SelectProfile value)? selectProfile,
    TResult? Function(_ChangeAccessLevel value)? changeAccessLevel,
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated() when profileUpdated != null:
        return profileUpdated(_that);
      case _SelectProfile() when selectProfile != null:
        return selectProfile(_that);
      case _ChangeAccessLevel() when changeAccessLevel != null:
        return changeAccessLevel(_that);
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
    TResult Function(UserProfile profile)? profileUpdated,
    TResult Function(String profileId)? selectProfile,
    TResult Function(AccessLevel level)? changeAccessLevel,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated() when profileUpdated != null:
        return profileUpdated(_that.profile);
      case _SelectProfile() when selectProfile != null:
        return selectProfile(_that.profileId);
      case _ChangeAccessLevel() when changeAccessLevel != null:
        return changeAccessLevel(_that.level);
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
    required TResult Function(UserProfile profile) profileUpdated,
    required TResult Function(String profileId) selectProfile,
    required TResult Function(AccessLevel level) changeAccessLevel,
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated():
        return profileUpdated(_that.profile);
      case _SelectProfile():
        return selectProfile(_that.profileId);
      case _ChangeAccessLevel():
        return changeAccessLevel(_that.level);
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
    TResult? Function(UserProfile profile)? profileUpdated,
    TResult? Function(String profileId)? selectProfile,
    TResult? Function(AccessLevel level)? changeAccessLevel,
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileUpdated() when profileUpdated != null:
        return profileUpdated(_that.profile);
      case _SelectProfile() when selectProfile != null:
        return selectProfile(_that.profileId);
      case _ChangeAccessLevel() when changeAccessLevel != null:
        return changeAccessLevel(_that.level);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProfileUpdated implements HomeEvent {
  const _ProfileUpdated(this.profile);

  final UserProfile profile;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileUpdatedCopyWith<_ProfileUpdated> get copyWith =>
      __$ProfileUpdatedCopyWithImpl<_ProfileUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileUpdated &&
            (identical(other.profile, profile) || other.profile == profile));
  }

  @override
  int get hashCode => Object.hash(runtimeType, profile);

  @override
  String toString() {
    return 'HomeEvent.profileUpdated(profile: $profile)';
  }
}

/// @nodoc
abstract mixin class _$ProfileUpdatedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory _$ProfileUpdatedCopyWith(_ProfileUpdated value, $Res Function(_ProfileUpdated) _then) =
      __$ProfileUpdatedCopyWithImpl;
  @useResult
  $Res call({UserProfile profile});
}

/// @nodoc
class __$ProfileUpdatedCopyWithImpl<$Res> implements _$ProfileUpdatedCopyWith<$Res> {
  __$ProfileUpdatedCopyWithImpl(this._self, this._then);

  final _ProfileUpdated _self;
  final $Res Function(_ProfileUpdated) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? profile = null,
  }) {
    return _then(_ProfileUpdated(
      null == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as UserProfile,
    ));
  }
}

/// @nodoc

class _SelectProfile implements HomeEvent {
  const _SelectProfile(this.profileId);

  final String profileId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SelectProfileCopyWith<_SelectProfile> get copyWith =>
      __$SelectProfileCopyWithImpl<_SelectProfile>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SelectProfile &&
            (identical(other.profileId, profileId) || other.profileId == profileId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, profileId);

  @override
  String toString() {
    return 'HomeEvent.selectProfile(profileId: $profileId)';
  }
}

/// @nodoc
abstract mixin class _$SelectProfileCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory _$SelectProfileCopyWith(_SelectProfile value, $Res Function(_SelectProfile) _then) =
      __$SelectProfileCopyWithImpl;
  @useResult
  $Res call({String profileId});
}

/// @nodoc
class __$SelectProfileCopyWithImpl<$Res> implements _$SelectProfileCopyWith<$Res> {
  __$SelectProfileCopyWithImpl(this._self, this._then);

  final _SelectProfile _self;
  final $Res Function(_SelectProfile) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? profileId = null,
  }) {
    return _then(_SelectProfile(
      null == profileId
          ? _self.profileId
          : profileId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _ChangeAccessLevel implements HomeEvent {
  const _ChangeAccessLevel(this.level);

  final AccessLevel level;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChangeAccessLevelCopyWith<_ChangeAccessLevel> get copyWith =>
      __$ChangeAccessLevelCopyWithImpl<_ChangeAccessLevel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChangeAccessLevel &&
            (identical(other.level, level) || other.level == level));
  }

  @override
  int get hashCode => Object.hash(runtimeType, level);

  @override
  String toString() {
    return 'HomeEvent.changeAccessLevel(level: $level)';
  }
}

/// @nodoc
abstract mixin class _$ChangeAccessLevelCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory _$ChangeAccessLevelCopyWith(
          _ChangeAccessLevel value, $Res Function(_ChangeAccessLevel) _then) =
      __$ChangeAccessLevelCopyWithImpl;
  @useResult
  $Res call({AccessLevel level});
}

/// @nodoc
class __$ChangeAccessLevelCopyWithImpl<$Res> implements _$ChangeAccessLevelCopyWith<$Res> {
  __$ChangeAccessLevelCopyWithImpl(this._self, this._then);

  final _ChangeAccessLevel _self;
  final $Res Function(_ChangeAccessLevel) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
  }) {
    return _then(_ChangeAccessLevel(
      null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as AccessLevel,
    ));
  }
}

/// @nodoc
mixin _$HomeState {
  UserProfile get currentProfile;
  List<UserProfile> get availableProfiles;
  Map<Capability, bool> get capabilityAccess;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeStateCopyWith<HomeState> get copyWith =>
      _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeState &&
            (identical(other.currentProfile, currentProfile) ||
                other.currentProfile == currentProfile) &&
            const DeepCollectionEquality().equals(other.availableProfiles, availableProfiles) &&
            const DeepCollectionEquality().equals(other.capabilityAccess, capabilityAccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentProfile,
      const DeepCollectionEquality().hash(availableProfiles),
      const DeepCollectionEquality().hash(capabilityAccess));

  @override
  String toString() {
    return 'HomeState(currentProfile: $currentProfile, availableProfiles: $availableProfiles, capabilityAccess: $capabilityAccess)';
  }
}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) =
      _$HomeStateCopyWithImpl;
  @useResult
  $Res call(
      {UserProfile currentProfile,
      List<UserProfile> availableProfiles,
      Map<Capability, bool> capabilityAccess});
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res> implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentProfile = null,
    Object? availableProfiles = null,
    Object? capabilityAccess = null,
  }) {
    return _then(_self.copyWith(
      currentProfile: null == currentProfile
          ? _self.currentProfile
          : currentProfile // ignore: cast_nullable_to_non_nullable
              as UserProfile,
      availableProfiles: null == availableProfiles
          ? _self.availableProfiles
          : availableProfiles // ignore: cast_nullable_to_non_nullable
              as List<UserProfile>,
      capabilityAccess: null == capabilityAccess
          ? _self.capabilityAccess
          : capabilityAccess // ignore: cast_nullable_to_non_nullable
              as Map<Capability, bool>,
    ));
  }
}

/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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
    TResult Function(_HomeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomeState() when $default != null:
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
    TResult Function(_HomeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomeState():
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
    TResult? Function(_HomeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomeState() when $default != null:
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
    TResult Function(UserProfile currentProfile, List<UserProfile> availableProfiles,
            Map<Capability, bool> capabilityAccess)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomeState() when $default != null:
        return $default(_that.currentProfile, _that.availableProfiles, _that.capabilityAccess);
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
    TResult Function(UserProfile currentProfile, List<UserProfile> availableProfiles,
            Map<Capability, bool> capabilityAccess)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomeState():
        return $default(_that.currentProfile, _that.availableProfiles, _that.capabilityAccess);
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
    TResult? Function(UserProfile currentProfile, List<UserProfile> availableProfiles,
            Map<Capability, bool> capabilityAccess)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomeState() when $default != null:
        return $default(_that.currentProfile, _that.availableProfiles, _that.capabilityAccess);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _HomeState implements HomeState {
  const _HomeState(
      {required this.currentProfile,
      required final List<UserProfile> availableProfiles,
      required final Map<Capability, bool> capabilityAccess})
      : _availableProfiles = availableProfiles,
        _capabilityAccess = capabilityAccess;

  @override
  final UserProfile currentProfile;
  final List<UserProfile> _availableProfiles;
  @override
  List<UserProfile> get availableProfiles {
    if (_availableProfiles is EqualUnmodifiableListView) return _availableProfiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableProfiles);
  }

  final Map<Capability, bool> _capabilityAccess;
  @override
  Map<Capability, bool> get capabilityAccess {
    if (_capabilityAccess is EqualUnmodifiableMapView) return _capabilityAccess;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_capabilityAccess);
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HomeStateCopyWith<_HomeState> get copyWith =>
      __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HomeState &&
            (identical(other.currentProfile, currentProfile) ||
                other.currentProfile == currentProfile) &&
            const DeepCollectionEquality().equals(other._availableProfiles, _availableProfiles) &&
            const DeepCollectionEquality().equals(other._capabilityAccess, _capabilityAccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentProfile,
      const DeepCollectionEquality().hash(_availableProfiles),
      const DeepCollectionEquality().hash(_capabilityAccess));

  @override
  String toString() {
    return 'HomeState(currentProfile: $currentProfile, availableProfiles: $availableProfiles, capabilityAccess: $capabilityAccess)';
  }
}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) =
      __$HomeStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {UserProfile currentProfile,
      List<UserProfile> availableProfiles,
      Map<Capability, bool> capabilityAccess});
}

/// @nodoc
class __$HomeStateCopyWithImpl<$Res> implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentProfile = null,
    Object? availableProfiles = null,
    Object? capabilityAccess = null,
  }) {
    return _then(_HomeState(
      currentProfile: null == currentProfile
          ? _self.currentProfile
          : currentProfile // ignore: cast_nullable_to_non_nullable
              as UserProfile,
      availableProfiles: null == availableProfiles
          ? _self._availableProfiles
          : availableProfiles // ignore: cast_nullable_to_non_nullable
              as List<UserProfile>,
      capabilityAccess: null == capabilityAccess
          ? _self._capabilityAccess
          : capabilityAccess // ignore: cast_nullable_to_non_nullable
              as Map<Capability, bool>,
    ));
  }
}

// dart format on
