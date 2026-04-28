part of 'home_bloc.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState({
    required UserProfile currentProfile,
    required List<UserProfile> availableProfiles,
    required Map<Capability, bool> capabilityAccess,
  }) = _HomeState;
}
