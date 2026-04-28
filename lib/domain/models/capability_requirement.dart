import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_role.dart';

final class CapabilityRequirement {
  const CapabilityRequirement({
    required this.allowedRoles,
    required this.minAccessLevel,
  });

  final Set<UserRole> allowedRoles;
  final AccessLevel minAccessLevel;
}
