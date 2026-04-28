import 'package:speakup/domain/models/capability.dart';

abstract final class AppRoutes {
  static const String home = '/';
  static const String requests = '/requests';
  static const String support = '/support';
  static const String advancedSearch = '/advanced-search';
  static const String organizerTeam = '/organizer-team';
  static const String accessDenied = '/access-denied';
  static const String upgrade = '/upgrade';

  /// Таблица «путь → требуемая capability».
  /// Guard проверяет только маршруты из этого словаря.
  static const Map<String, Capability> capabilityForPath = <String, Capability>{
    requests: Capability.viewRequests,
    support: Capability.openSupport,
    advancedSearch: Capability.useAdvancedSearch,
    organizerTeam: Capability.manageOrganizerTeam,
  };

  /// Таблица «capability → путь».
  /// Используется для навигации в UI.
  static const Map<Capability, String> pathForCapability = <Capability, String>{
    Capability.viewRequests: requests,
    Capability.openSupport: support,
    Capability.useAdvancedSearch: advancedSearch,
    Capability.manageOrganizerTeam: organizerTeam,
  };
}
