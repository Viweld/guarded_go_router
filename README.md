# SpeakUp — Capability Routing Prototype

Flutter-прототип функциональности **Capability Routing**: централизованная модель доступов, единый routing-guard, типизированный denial flow и переключение тестовых профилей.

---

## Запуск

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Тесты:

```bash
flutter test test/domain/services/capability_service_test.dart
```

---

## Тестовые профили

| Профиль        | Роль       | Тариф | Requests | Support | Adv. Search | Org. Team |
|----------------|------------|-------|----------|---------|-------------|-----------|
| Speaker Free   | speaker    | free  | ✅        | ✅       | ❌ (upgrade) | ❌ (role)  |
| Speaker Pro    | speaker    | pro   | ✅        | ✅       | ✅           | ❌ (role)  |
| Organizer Pro  | organizer  | pro   | ✅        | ✅       | ✅           | ✅         |

---

## Capability-модель

### Центральные типы (`lib/domain/models/`)

| Тип                    | Вид          | Описание                                               |
|------------------------|--------------|--------------------------------------------------------|
| `UserRole`             | `enum`       | `speaker`, `organizer`                                 |
| `AccessLevel`          | `enum`       | `free`, `pro`; порядок индексов кодирует иерархию      |
| `Capability`           | `enum`       | 4 capability, каждая знает свой `routePath`            |
| `CapabilityRequirement`| `final class`| Пара `{allowedRoles, minAccessLevel}` — правило доступа |
| `UserProfile`          | `final class`| Иммутабельный объект с `copyWith`                       |
| `DenialReason`         | `sealed class`| `UpgradeRequired` или `RoleMismatch` — типизированная причина отказа |

### CapabilityService (`lib/domain/services/`)

Единственная точка правды. Хранит таблицу правил `Map<Capability, CapabilityRequirement>`.

```dart
// Проверить доступ
bool hasCapability(UserProfile profile, Capability capability)

// Получить типизированную причину отказа (null = доступ есть)
DenialReason? resolveDenial(UserProfile profile, Capability capability)
```

Для добавления новой capability достаточно:
1. Добавить значение в `enum Capability` (с `routePath`); строки для UI — в виджетах presentation (см. `SectionTile`, `AccessDeniedScreen` и т.д.).
2. Добавить строчку в таблицу `_rules` в `CapabilityService`.
3. Добавить маршрут в `app_routes.dart`.

---

## Routing и Denial Flow

### Guard (`lib/core/router/app_router.dart`)

`GoRouter.redirect` — единственное место, где принимается решение «пускать / нет»:

```
context.go('/advanced-search')
  ↓
redirect() смотрит capabilityForPath[path]
  ↓ capability найдена
CapabilityService.hasCapability(currentProfile, capability)
  ├── true  → открываем экран
  └── false → redirect на /access-denied?capability=useAdvancedSearch
```

`GoRouterRefreshStream` подписывается на `profileStream` → при смене профиля `refreshListenable` уведомляет `GoRouter`, который заново запускает `redirect`. Это обеспечивает автоматическую реакцию на смену профиля без ручного перехода.

### Denial Flow

```
AccessDeniedBloc(capability)
  ↓ в конструкторе
CapabilityService.resolveDenial() → DenialReason
  ├── UpgradeRequired → показываем кнопку "Upgrade to Pro"
  │     ↓ тап
  │   /upgrade → UpgradeBloc → repo.changeAccessLevel(pro)
  │     ↓ stream emits → RefreshListenable → redirect → пускает
  │   context.go('/') → пользователь переходит куда хотел
  └── RoleMismatch   → показываем "Назад на главную"
```

`DenialReason` — это `sealed class` (чистый Dart 3, без freezed). Исчерпывающий `switch` в UI гарантирует обработку всех случаев на этапе компиляции.

---

## Архитектура проекта

```
lib/
├── core/
│   ├── di/          — get_it + injectable (синхронная инициализация)
│   └── router/      — GoRouter + redirect guard + GoRouterRefreshStream
├── domain/
│   ├── models/      — чистый Dart (без freezed, без кодогенерации)
│   ├── repositories/— абстракции
│   └── services/    — CapabilityService (@lazySingleton)
├── data/
│   ├── sources/     — TestProfilesSource (3 const-профиля)
│   └── repositories/— ProfileRepositoryImpl (in-memory, StreamController)
└── features/
    ├── home/        — HomeBloc + переключатель профилей/тарифа
    ├── requests/    — stub
    ├── support/     — stub
    ├── advanced_search/ — stub
    ├── organizer_team/  — stub
    ├── access_denied/   — AccessDeniedBloc (@factoryParam Capability)
    └── upgrade/         — UpgradeBloc
```

**DI-правила:**
- Сервисы и репозитории — `@lazySingleton`
- Bloc'и — `@injectable` (фабрики); аргументы экрана — `@factoryParam`
- Зависимости только через конструкторы; `getIt.get()` — только в guard'е роутера

**Freezed** — только в Bloc-слое (`*_event.dart`, `*_state.dart`, `*_effect.dart`).

---

## Точки расширения

1. **Новая capability** — одна строчка в `CapabilityService._rules` + значение в `Capability` enum.
2. **Новая роль или тариф** — добавить в `UserRole` / `AccessLevel`, поправить правила.
3. **Новый тип отказа** — добавить `final class MyDenial extends DenialReason`; компилятор укажет все `switch`, которые нужно дополнить.
4. **Реальный backend** — заменить `ProfileRepositoryImpl` на сетевую реализацию; `ProfileRepository` абстракция и всё остальное не меняются.
5. **Remote-config для правил** — `CapabilityService` становится stateful, получает поток правил; все потребители уже ходят через него (`@lazySingleton`), ничего перенастраивать не нужно.
6. **Персистентность** — добавить `ProfileLocalStorage` и вызывать его в `ProfileRepositoryImpl`; доменный слой не трогаем.
