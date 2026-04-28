import 'package:flutter_test/flutter_test.dart';
import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/models/user_role.dart';
import 'package:speakup/domain/services/capability_service.dart';

void main() {
  group('CapabilityService', () {
    test('resolveDenial: неверная роль → RoleMismatch', () {
      final CapabilityService service = CapabilityService();

      const UserProfile speakerPro = UserProfile(
        id: '1',
        name: 'Speaker',
        role: UserRole.speaker,
        accessLevel: AccessLevel.pro,
      );

      final DenialReason? denial = service.resolveDenial(
        speakerPro,
        Capability.manageOrganizerTeam,
      );

      expect(denial, isA<RoleMismatch>());
      expect((denial! as RoleMismatch).currentRole, UserRole.speaker);
    });

    test('resolveDenial: верная роль и низкий тариф → UpgradeRequired', () {
      final CapabilityService service = CapabilityService();

      const UserProfile organizerFree = UserProfile(
        id: '2',
        name: 'Organizer',
        role: UserRole.organizer,
        accessLevel: AccessLevel.free,
      );

      final DenialReason? denial = service.resolveDenial(
        organizerFree,
        Capability.useAdvancedSearch,
      );

      expect(denial, isA<UpgradeRequired>());
      final UpgradeRequired upgradeReason = denial! as UpgradeRequired;
      expect(upgradeReason.requiredLevel, AccessLevel.pro);
      expect(upgradeReason.currentLevel, AccessLevel.free);
    });
  });
}
