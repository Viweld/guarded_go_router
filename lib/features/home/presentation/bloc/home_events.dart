part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  const factory HomeEvent.profileUpdated(UserProfile profile) = _ProfileUpdated;
  const factory HomeEvent.selectProfile(String profileId) = _SelectProfile;
  const factory HomeEvent.changeAccessLevel(AccessLevel level) = _ChangeAccessLevel;
}
