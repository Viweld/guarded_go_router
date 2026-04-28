part of 'upgrade_bloc.dart';

@freezed
sealed class UpgradeState with _$UpgradeState {
  const factory UpgradeState({
    required AccessLevel currentLevel,
    required bool isLoading,
    UpgradeEffect? effect,
  }) = _UpgradeState;
}
