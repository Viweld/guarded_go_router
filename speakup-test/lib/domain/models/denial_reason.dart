import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_role.dart';

/// Typed denial reason. Sealed — компилятор требует исчерпывающего switch.
sealed class DenialReason {
  const DenialReason();
}

/// Доступ закрыт из-за недостаточного тарифа — переход в upgrade flow.
final class UpgradeRequired extends DenialReason {
  const UpgradeRequired({
    required this.currentLevel,
    required this.requiredLevel,
  });

  final AccessLevel currentLevel;
  final AccessLevel requiredLevel;
}

/// Доступ закрыт из-за несовпадения роли — upgrade не поможет.
final class RoleMismatch extends DenialReason {
  const RoleMismatch({
    required this.currentRole,
    required this.requiredRoles,
  });

  final UserRole currentRole;
  final Set<UserRole> requiredRoles;
}
