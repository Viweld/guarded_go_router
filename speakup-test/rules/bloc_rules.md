# Правила архитектуры BLoC (Effect-Based)

## 1. Изоляция бизнес-логики (BLoC)
**Запрещено**:
- Использовать `BuildContext`.
- Использовать `Navigator`, `AppRouter`, `AutoRouter`.
- Использовать `ScaffoldMessenger`, `showDialog`, `showModalBottomSheet`.
- Импортировать любые UI-библиотеки (кроме базовых, если необходимо, но лучше избегать).

**Требуется**:
- Все UI-эффекты (навигация, тосты, диалоги) должны быть представлены как объекты `Effect` (Sealed Class).
- Эффекты передаются через `State`.
- Эффекты следует использовать только в том случае, если инициатива навигации или открытия диалогов исходит от BLoC. В простых случаях (например, переход по клику без логики) можно использовать навигацию из UI, но это противоречит п.1 "Запрещено использовать Navigator/AppRouter".
  **Уточнение**: Если действие требует бизнес-логики (валидация, отправка данных) -> BLoC -> Effect -> UI. Если действие чисто UI (назад без сохранения) -> можно обсудить исключения, но по умолчанию Effect.
  **Строгое правило**: Эффекты использовать только если инициатива навигации или открытия диалогов исходит от BLoC (например, после успешного сохранения).

## 2. Структура файлов
- `<feature>_bloc.dart`: Логика BLoC.
- `<feature>_event.dart`: События (Freezed Union).
- `<feature>_state.dart`: Состояние (Freezed Class).
- `<feature>_effect.dart`: Эффекты (Freezed Sealed Class).

## 3. Определение Эффектов
- Создать файл `<feature>_effect.dart`.
- Использовать `@freezed` и `sealed class`.
- Именовать: `<Feature>Effect`.

## 4. Определение Состояния
- Добавить поле `Effect? effect` в класс состояния.
- Состояние должно быть неизменяемым (Immutable).

## 5. Определение Событий
- Добавить событие `effectHandled` для сброса эффекта.
- Пример: `const factory FeatureEvent.effectHandled() = _EffectHandled;`

## 6. Логика BLoC
- **Эмиссия эффекта**: `emit(state.copyWith(effect: FeatureEffect.someEffect()));`
- **Обработка сброса**:
  ```dart
  on<_EffectHandled>((event, emit) {
    emit(state.copyWith(effect: null));
  });
  ```
- **Запрещено**: Использовать `await` для ожиданий действий UI (закрытие диалога и т.п.).
- **Разрешено**: Реагировать на новые события, приходящие от UI после завершения действий.

## 7. Обработка ошибок
- При использовании `try-catch` блоков для обработки неизвестных ошибок (`Object`, `dynamic`, или без указания типа), **обязательно** завершайте catch-блок оператором `rethrow`.
- Это обеспечивает корректное распространение исключений и позволяет логировать ошибки на более высоких уровнях.
- **Пример**:
  ```dart
  try {
    final result = await _repository.getData();
    emit(state.copyWith(data: result));
  } catch (e) {
    emit(state.copyWith(error: e.toString()));
    rethrow; // Обязательно!
  }
  ```
- **Исключение**: Если вы обрабатываете специфический тип ошибки и полностью справляетесь с ней, `rethrow` может не требоваться.

## 8. Изоляция Данных в Состоянии (State)
- **Запрещено**: Хранить какие-либо бизнес-данные (например, ID, email, флаги флоу) в виде полей класса BLoC (instance variables).
- **Требуется**: Любые входящие аргументы экрана и изменяемые в процессе работы переменные должны храниться исключительно в классе состояния (`State`).
- В конструкторе BLoC вы должны прокидывать параметры прямо в `super(_initialState(...))` или использовать `this.state` для доступа к ним в методах.

## 9. Повторяющиеся Паттерны Реализации BLoC
Основываясь на кодовой базе проекта, BLoC-классы должны строиться по следующим паттернам:

### 9.1. Конструктор и Инъекция Зависимостей (DI)
- Зависимости (репозитории) передаются как позиционные параметры: `this._myRepository`.
- Аргументы, специфичные для экрана (`@factoryParam`), передаются как именованные параметры и сразу прокидываются в инициализирующий factory-метод состояния.
- Вызов метода `on<Event>` выполняется в теле конструктора через `event.map(...)`.
```dart
@injectable
class MyBloc extends Bloc<MyEvent, MyState> {
  final MyRepository _myRepository;

  MyBloc(
    this._myRepository, {
    @factoryParam required MyArgument argument,
  }) : super(_initialState(argument: argument)) {
    on<MyEvent>(
      (event, emit) => event.map(
        init: (_) => _onInit(emit),
        submit: (_) => _onSubmit(emit),
        effectHandled: (_) => _onEffectHandled(emit),
      ),
    );
  }

  static MyState _initialState({required MyArgument argument}) =>
      MyState(argument: argument, isLoading: false);
// ...
```

### 9.2. Обработчики Событий (`_onEvent`)
- На каждое событие из `Freezed` создаётся отдельный приватный метод `_onFeatureEvent(...)`.
- Для доступа к текущему состоянию внутри BLoC используется **`super.state`** или геттер `state`. Это позволяет получать доступ к данным экрана (аргументам) через `state.argument`.

## 10. Реализация UI (Screen & Content)
- Разделять экран на `<Name>Screen` и `<Name>Content`.
- `<Name>Screen`:
  - Отвечает за `BlocProvider` (DI). Используйте `appLocator<<Name>Bloc>()` для создания.
  - Отвечает за прослушивание состояния и эффектов.
  - Возвращает `<Name>Content`.

### Правила выбора виджета Bloc
1. **ЕСЛИ** в `State` есть поле `effect`:
   - Использовать **`BlocConsumer`**.
   - **`listenWhen`**: `(p, c) => p.effect != c.effect`.
   - **`listener`**:
     1. Получить эффект: `final effect = state.effect; if (effect == null) return;`
     2. Обработать эффект используя паттерн-матчинг Freezed (`.when()` или `.map()`). **Запрещено** использовать обычный `switch`.
     3. Сбросить эффект: `context.read<Bloc>().add(const Event.effectHandled());`
2. **ЕСЛИ** в `State` НЕТ поля `effect` (простой экран):
   - Использовать **`BlocBuilder`**.

## 11. Пример структуры Listener
Так как эффекты генерируются через Freezed, обработка должна выполняться через `.when()`:
```dart
listener: (context, state) {
  final effect = state.effect;
  if (effect == null) return;
  
  effect.when(
    effectOne: () {
      // action
    },
    effectTwo: (String someParam) {
      // action
    },
  );
  
  context.read<MyBloc>().add(const MyEvent.effectHandled());
}
```
