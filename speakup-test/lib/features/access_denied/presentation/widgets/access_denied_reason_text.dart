import 'package:flutter/material.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/domain/models/user_role.dart';

class AccessDeniedReasonText extends StatelessWidget {
  const AccessDeniedReasonText({super.key, this.reason});

  final DenialReason? reason;

  @override
  Widget build(BuildContext context) {
    if (reason == null) {
      return const Text('Access is restricted.');
    }
    return switch (reason!) {
      UpgradeRequired(:final AccessLevel requiredLevel) => Text(
          'This feature requires the ${switch (requiredLevel) {
            AccessLevel.free => 'Free',
            AccessLevel.pro => 'Pro',
          }} plan.\n'
          'Upgrade your subscription to unlock it.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.black54),
        ),
      RoleMismatch(:final Set<UserRole> requiredRoles) => Text(
          'This feature is available only for: '
          '${requiredRoles.map((UserRole r) => switch (r) {
                UserRole.speaker => 'Speaker',
                UserRole.organizer => 'Organizer',
              }).join(', ')}.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.black54),
        ),
    };
  }
}
