part of 'access_denied_bloc.dart';

@freezed
sealed class AccessDeniedEffect with _$AccessDeniedEffect {
  const factory AccessDeniedEffect.openUpgrade() = _OpenUpgrade;
  const factory AccessDeniedEffect.popBack() = _PopBack;
}
