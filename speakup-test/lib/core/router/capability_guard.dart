import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/domain/repositories/profile_repository.dart';
import 'package:speakup/domain/services/capability_service.dart';

/// Класс для централизованной логики редиректов на основе доступов (Capabilities).
///
/// Выделен в отдельный класс для:
/// 1. Тестируемости (можно тестировать редирект отдельно от GoRouter).
/// 2. Соблюдения Single Responsibility Principle (маршрутизатор только маршрутизирует, гвард проверяет доступы).
class CapabilityGuard {
  const CapabilityGuard({
    required ProfileRepository profileRepository,
    required CapabilityService capabilityService,
  })  : _profileRepository = profileRepository,
        _capabilityService = capabilityService;

  final ProfileRepository _profileRepository;
  final CapabilityService _capabilityService;

  String? redirect(BuildContext context, GoRouterState state) {
    final String path = state.matchedLocation;

    // Получаем capability, привязанную к этому пути
    final capability = AppRoutes.capabilityForPath[path];

    // Если путь не требует capability (например, главная), разрешаем переход
    if (capability == null) return null;

    // Проверяем наличие доступа у текущего профиля
    final bool hasAccess = _capabilityService.hasCapability(
      _profileRepository.currentProfile,
      capability,
    );

    // Если доступ есть, разрешаем переход
    if (hasAccess) return null;

    // Иначе редиректим на страницу "Доступ запрещен"
    // Добавляем 'from', чтобы знать, куда пользователь хотел попасть
    return '${AppRoutes.accessDenied}?capability=${capability.name}&from=$path';
  }
}
