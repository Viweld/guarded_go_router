import 'package:flutter/foundation.dart';
import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_role.dart';

@immutable
final class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.role,
    required this.accessLevel,
  });

  final String id;
  final String name;
  final UserRole role;
  final AccessLevel accessLevel;

  UserProfile copyWith({
    UserRole? role,
    AccessLevel? accessLevel,
  }) =>
      UserProfile(
        id: id,
        name: name,
        role: role ?? this.role,
        accessLevel: accessLevel ?? this.accessLevel,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfile &&
          id == other.id &&
          name == other.name &&
          role == other.role &&
          accessLevel == other.accessLevel;

  @override
  int get hashCode => Object.hash(id, name, role, accessLevel);

  @override
  String toString() => 'UserProfile(id: $id, name: $name, role: $role, accessLevel: $accessLevel)';
}
