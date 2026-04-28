import 'package:flutter/material.dart';
import 'package:speakup/core/widgets/subpage_app_bar.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/features/access_denied/presentation/widgets/access_denied_actions.dart';
import 'package:speakup/features/access_denied/presentation/widgets/access_denied_reason_text.dart';

class AccessDeniedContent extends StatelessWidget {
  final Capability capability;
  final DenialReason? denialReason;

  const AccessDeniedContent({super.key, required this.capability, this.denialReason});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SubpageAppBar(
        title: 'Access Denied',
        backgroundColor: Colors.red.shade50,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.lock_outline, size: 80, color: Colors.red),
            const SizedBox(height: 24),
            Text(
              switch (capability) {
                Capability.viewRequests => 'Requests',
                Capability.openSupport => 'Support',
                Capability.useAdvancedSearch => 'Advanced Search',
                Capability.manageOrganizerTeam => 'Organizer Team',
              },
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            AccessDeniedReasonText(reason: denialReason),
            const SizedBox(height: 32),
            AccessDeniedActions(reason: denialReason),
          ],
        ),
      ),
    );
  }
}
