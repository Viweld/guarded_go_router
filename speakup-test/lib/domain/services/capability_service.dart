import 'package:injectable/injectable.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/capability_requirement.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/models/user_role.dart';

/// Единый компонент логики доступа.
///
/// Stateless: хранит только статическую таблицу правил.
/// @lazySingleton — не ради защиты состояния, а ради:
/// - единой таблицы правил для всех потребителей;
/// - готовности к добавлению изменяемого состояния (remote-config);
/// - удобной подмены на mock в тестах.
@lazySingleton
class CapabilityService {
  static const Map<Capability, CapabilityRequirement> _rules = <Capability, CapabilityRequirement>{
    Capability.viewRequests: CapabilityRequirement(
      allowedRoles: <UserRole>{UserRole.speaker, UserRole.organizer},
      minAccessLevel: AccessLevel.free,
    ),
    Capability.openSupport: CapabilityRequirement(
      allowedRoles: <UserRole>{UserRole.speaker, UserRole.organizer},
      minAccessLevel: AccessLevel.free,
    ),
    Capability.useAdvancedSearch: CapabilityRequirement(
      allowedRoles: <UserRole>{UserRole.speaker, UserRole.organizer},
      minAccessLevel: AccessLevel.pro,
    ),
    Capability.manageOrganizerTeam: CapabilityRequirement(
      allowedRoles: <UserRole>{UserRole.organizer},
      minAccessLevel: AccessLevel.pro,
    ),
  };

  CapabilityRequirement requirementFor(Capability capability) => _rules[capability]!;

  /// Возвращает true если профиль удовлетворяет обоим условиям: роль + уровень.
  bool hasCapability(UserProfile profile, Capability capability) {
    final CapabilityRequirement req = requirementFor(capability);
    return req.allowedRoles.contains(profile.role) && profile.accessLevel >= req.minAccessLevel;
  }

  /// null = доступ есть.
  /// Сначала проверяем роль — она не меняется через upgrade.
  DenialReason? resolveDenial(UserProfile profile, Capability capability) {
    if (hasCapability(profile, capability)) return null;

    final CapabilityRequirement req = requirementFor(capability);

    if (!req.allowedRoles.contains(profile.role)) {
      return RoleMismatch(
        currentRole: profile.role,
        requiredRoles: req.allowedRoles,
      );
    }

    return UpgradeRequired(
      currentLevel: profile.accessLevel,
      requiredLevel: req.minAccessLevel,
    );
  }
}
