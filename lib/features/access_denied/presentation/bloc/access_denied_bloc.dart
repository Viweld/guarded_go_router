import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';
import 'package:speakup/domain/services/capability_service.dart';

part 'access_denied_bloc.freezed.dart';

part 'access_denied_events.dart';

part 'access_denied_states.dart';

part 'access_denied_effect.dart';

@injectable
class AccessDeniedBloc extends Bloc<AccessDeniedEvent, AccessDeniedState> {
  AccessDeniedBloc(
    ProfileRepository repo,
    CapabilityService caps, {
    @factoryParam required Capability capability,
  }) : super(
          AccessDeniedState(
            capability: capability,
            denialReason: caps.resolveDenial(repo.currentProfile, capability),
          ),
        ) {
    on<AccessDeniedEvent>(
      (AccessDeniedEvent event, Emitter<AccessDeniedState> emit) => event.map(
        upgradeTapped: (_) => _onUpgradeTapped(emit),
        backTapped: (_) => _onBackTapped(emit),
        effectHandled: (_) => _onEffectHandled(emit),
      ),
    );
  }

  void _onUpgradeTapped(Emitter<AccessDeniedState> emit) {
    emit(state.copyWith(effect: const AccessDeniedEffect.openUpgrade()));
  }

  void _onBackTapped(Emitter<AccessDeniedState> emit) {
    emit(state.copyWith(effect: const AccessDeniedEffect.popBack()));
  }

  void _onEffectHandled(Emitter<AccessDeniedState> emit) {
    emit(state.copyWith(effect: null));
  }
}
