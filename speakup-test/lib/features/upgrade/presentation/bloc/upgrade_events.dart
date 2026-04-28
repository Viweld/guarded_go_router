part of 'upgrade_bloc.dart';

@freezed
sealed class UpgradeEvent with _$UpgradeEvent {
  const factory UpgradeEvent.upgradeTapped() = _UpgradeTapped;
  const factory UpgradeEvent.effectHandled() = _EffectHandled;
}
