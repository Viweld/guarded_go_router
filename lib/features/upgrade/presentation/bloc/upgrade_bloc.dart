import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';

part 'upgrade_bloc.freezed.dart';

part 'upgrade_events.dart';

part 'upgrade_states.dart';

part 'upgrade_effect.dart';

@injectable
class UpgradeBloc extends Bloc<UpgradeEvent, UpgradeState> {
  UpgradeBloc(ProfileRepository repo)
      : _repo = repo,
        super(
          UpgradeState(
            currentLevel: repo.currentProfile.accessLevel,
            isLoading: false,
          ),
        ) {
    on<UpgradeEvent>(
      (UpgradeEvent event, Emitter<UpgradeState> emit) => event.map(
        upgradeTapped: (_) => _onUpgradeTapped(emit),
        effectHandled: (_) => _onEffectHandled(emit),
      ),
    );
  }

  final ProfileRepository _repo;

  Future<void> _onUpgradeTapped(Emitter<UpgradeState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _repo.changeAccessLevel(AccessLevel.pro);
      emit(state.copyWith(
        isLoading: false,
        currentLevel: AccessLevel.pro,
        effect: const UpgradeEffect.completed(),
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      rethrow;
    }
  }

  void _onEffectHandled(Emitter<UpgradeState> emit) {
    emit(state.copyWith(effect: null));
  }
}
