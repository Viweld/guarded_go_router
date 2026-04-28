import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_profile.dart';

/// Контракт репозитория профиля.
///
/// [profileStream] — broadcast-стрим. НЕ эмитит текущее значение новым
/// подписчикам. Инициальное состояние всегда читается через [currentProfile].
///
/// Каждое мутирующее действие синхронно обновляет [currentProfile]
/// и публикует новый профиль в [profileStream].
abstract class ProfileRepository {
  Stream<UserProfile> get profileStream;
  UserProfile get currentProfile;
  List<UserProfile> get availableProfiles;

  Future<void> selectProfile(String profileId);
  Future<void> changeAccessLevel(AccessLevel level);
  Future<void> dispose();
}
