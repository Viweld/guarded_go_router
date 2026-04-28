import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:speakup/data/sources/test_profiles_source.dart';
import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(TestProfilesSource source)
      : _source = source,
        _currentProfile = source.profiles.first;

  final TestProfilesSource _source;
  final StreamController<UserProfile> _controller = StreamController<UserProfile>.broadcast();

  UserProfile _currentProfile;

  @override
  UserProfile get currentProfile => _currentProfile;

  @override
  List<UserProfile> get availableProfiles => _source.profiles;

  @override
  Stream<UserProfile> get profileStream => _controller.stream;

  @override
  Future<void> selectProfile(String profileId) async {
    _currentProfile = _source.profiles.firstWhere((UserProfile p) => p.id == profileId);
    _controller.add(_currentProfile);
  }

  @override
  Future<void> changeAccessLevel(AccessLevel level) async {
    _currentProfile = _currentProfile.copyWith(accessLevel: level);
    _controller.add(_currentProfile);
  }

  @disposeMethod
  @override
  Future<void> dispose() => _controller.close();
}
