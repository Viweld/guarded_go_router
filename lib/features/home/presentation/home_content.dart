import 'package:flutter/material.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/models/user_role.dart';
import 'package:speakup/features/home/presentation/widgets/access_level_toggle.dart';
import 'package:speakup/features/home/presentation/widgets/home_section_card.dart';
import 'package:speakup/features/home/presentation/widgets/profile_selector.dart';
import 'package:speakup/features/home/presentation/widgets/section_tile.dart';

class HomeContent extends StatelessWidget {
  final UserProfile currentProfile;
  final List<UserProfile> availableProfiles;
  final Map<Capability, bool> capabilityAccess;

  const HomeContent({
    super.key,
    required this.currentProfile,
    required this.availableProfiles,
    required this.capabilityAccess,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpeakUp'),
        centerTitle: false,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              avatar: const Icon(Icons.person_outline, size: 18),
              label: Text(
                '${switch (currentProfile.role) {
                  UserRole.speaker => 'Speaker',
                  UserRole.organizer => 'Organizer',
                }} · ${switch (currentProfile.accessLevel) {
                  AccessLevel.free => 'Free',
                  AccessLevel.pro => 'Pro',
                }}',
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          HomeSectionCard(
            child: ProfileSelector(
              currentProfile: currentProfile,
              availableProfiles: availableProfiles,
            ),
          ),
          const SizedBox(height: 12),
          HomeSectionCard(
            child: AccessLevelToggle(currentProfile: currentProfile),
          ),
          const SizedBox(height: 20),
          Text(
            'Sections',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          SectionTile(
            capability: Capability.viewRequests,
            hasAccess: capabilityAccess[Capability.viewRequests]!,
            icon: Icons.inbox_outlined,
          ),
          SectionTile(
            capability: Capability.openSupport,
            hasAccess: capabilityAccess[Capability.openSupport]!,
            icon: Icons.support_agent_outlined,
          ),
          SectionTile(
            capability: Capability.useAdvancedSearch,
            hasAccess: capabilityAccess[Capability.useAdvancedSearch]!,
            icon: Icons.manage_search_outlined,
          ),
          SectionTile(
            capability: Capability.manageOrganizerTeam,
            hasAccess: capabilityAccess[Capability.manageOrganizerTeam]!,
            icon: Icons.groups_outlined,
          ),
        ],
      ),
    );
  }
}
