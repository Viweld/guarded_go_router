import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/domain/models/capability.dart';

class SectionTile extends StatelessWidget {
  const SectionTile({
    required this.capability,
    required this.hasAccess,
    required this.icon,
    super.key,
  });

  final Capability capability;
  final bool hasAccess;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(
          icon,
          color: hasAccess ? Theme.of(context).colorScheme.primary : Colors.grey,
          size: 32,
        ),
        title: Text(
          switch (capability) {
            Capability.viewRequests => 'Requests',
            Capability.openSupport => 'Support',
            Capability.useAdvancedSearch => 'Advanced Search',
            Capability.manageOrganizerTeam => 'Organizer Team',
          },
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: hasAccess ? null : Colors.grey,
          ),
        ),
        subtitle: Text(
          hasAccess ? 'Available' : 'Restricted',
          style: TextStyle(
            color: hasAccess ? Colors.green : Colors.red,
            fontSize: 12,
          ),
        ),
        trailing: Icon(
          hasAccess ? Icons.arrow_forward_ios : Icons.lock_outline,
          size: 18,
          color: hasAccess ? Colors.grey : Colors.red,
        ),
        onTap: () {
          final String? path = AppRoutes.pathForCapability[capability];
          if (path != null) {
            context.push(path);
          }
        },
      ),
    );
  }
}
