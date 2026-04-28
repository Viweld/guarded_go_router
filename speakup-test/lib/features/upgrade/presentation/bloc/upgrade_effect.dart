part of 'upgrade_bloc.dart';

@freezed
sealed class UpgradeEffect with _$UpgradeEffect {
  const factory UpgradeEffect.completed() = _Completed;
}
