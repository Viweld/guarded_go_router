import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';
import 'package:speakup/domain/services/capability_service.dart';

part 'home_bloc.freezed.dart';

part 'home_events.dart';

part 'home_states.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(
    ProfileRepository repo,
    CapabilityService caps,
  )   : _repo = repo,
        _caps = caps,
        super(_buildState(repo.currentProfile, repo.availableProfiles, caps)) {
    _subscription = repo.profileStream.listen(
      (UserProfile profile) => add(HomeEvent.profileUpdated(profile)),
    );
    on<HomeEvent>(
      (HomeEvent event, Emitter<HomeState> emit) => event.map(
        profileUpdated: (_ProfileUpdated e) => _onProfileUpdated(e.profile, emit),
        selectProfile: (_SelectProfile e) => _onSelectProfile(e.profileId, emit),
        changeAccessLevel: (_ChangeAccessLevel e) => _onChangeAccessLevel(e.level, emit),
      ),
    );
  }

  final ProfileRepository _repo;
  final CapabilityService _caps;
  late final StreamSubscription<UserProfile> _subscription;

  static HomeState _buildState(
    UserProfile profile,
    List<UserProfile> available,
    CapabilityService caps,
  ) =>
      HomeState(
        currentProfile: profile,
        availableProfiles: available,
        capabilityAccess: <Capability, bool>{
          for (final Capability c in Capability.values) c: caps.hasCapability(profile, c),
        },
      );

  Future<void> _onProfileUpdated(
    UserProfile profile,
    Emitter<HomeState> emit,
  ) async {
    emit(_buildState(profile, state.availableProfiles, _caps));
  }

  Future<void> _onSelectProfile(
    String profileId,
    Emitter<HomeState> emit,
  ) async {
    await _repo.selectProfile(profileId);
  }

  Future<void> _onChangeAccessLevel(
    AccessLevel level,
    Emitter<HomeState> emit,
  ) async {
    await _repo.changeAccessLevel(level);
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
