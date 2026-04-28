part of 'access_denied_bloc.dart';

@freezed
sealed class AccessDeniedEvent with _$AccessDeniedEvent {
  const factory AccessDeniedEvent.upgradeTapped() = _UpgradeTapped;
  const factory AccessDeniedEvent.backTapped() = _BackTapped;
  const factory AccessDeniedEvent.effectHandled() = _EffectHandled;
}
