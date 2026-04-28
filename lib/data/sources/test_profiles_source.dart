import 'package:injectable/injectable.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/models/user_role.dart';

@lazySingleton
class TestProfilesSource {
  List<UserProfile> get profiles => const <UserProfile>[
        UserProfile(
          id: 'speaker_free',
          name: 'Speaker Free',
          role: UserRole.speaker,
          accessLevel: AccessLevel.free,
        ),
        UserProfile(
          id: 'speaker_pro',
          name: 'Speaker Pro',
          role: UserRole.speaker,
          accessLevel: AccessLevel.pro,
        ),
        UserProfile(
          id: 'organizer_pro',
          name: 'Organizer Pro',
          role: UserRole.organizer,
          accessLevel: AccessLevel.pro,
        ),
      ];
}
