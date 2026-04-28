import 'package:flutter/material.dart';

import 'package:speakup/core/di/di.dart';
import 'package:speakup/core/widgets/subpage_app_bar.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';

class OrganizerTeamScreen extends StatelessWidget {
  const OrganizerTeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileRepository repo = getIt<ProfileRepository>();
    return Scaffold(
      appBar: const SubpageAppBar(title: 'Organizer Team'),
      body: StreamBuilder<UserProfile>(
        stream: repo.profileStream,
        initialData: repo.currentProfile,
        builder: (BuildContext context, AsyncSnapshot<UserProfile> snapshot) {
          final UserProfile profile = snapshot.requireData;
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(Icons.groups_outlined, size: 64, color: Colors.orange),
                const SizedBox(height: 16),
                const Text(
                  'Organizer Team',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Viewing as ${profile.name}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
