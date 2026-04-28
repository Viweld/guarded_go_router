part of 'access_denied_bloc.dart';

@freezed
sealed class AccessDeniedState with _$AccessDeniedState {
  const factory AccessDeniedState({
    required Capability capability,
    required DenialReason? denialReason,
    AccessDeniedEffect? effect,
  }) = _AccessDeniedState;
}
