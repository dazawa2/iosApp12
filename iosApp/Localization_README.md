# Локализация приложения "Диабет и Диета"

## Обзор

В приложение добавлена поддержка двух языков:
- 🇷🇺 **Русский** (основной язык)
- 🇬🇧 **Английский**

## Компоненты

### 1. LocalizationManager
**Файл:** `Managers/LocalizationManager.swift`

Менеджер локализации отвечает за:
- Хранение выбранного языка в UserDefaults
- Предоставление локализованных строк
- Управление текущим языком приложения

**Использование:**
```swift
@EnvironmentObject var localizationManager: LocalizationManager

// Получить локализованную строку
let text = localizationManager.localizedString(.settings)

// Проверить текущий язык
if localizationManager.currentLanguage == .russian {
    // ...
}

// Изменить язык
localizationManager.setLanguage(.english)
```

### 2. LanguagePickerView
**Файл:** `Screens/LanguagePickerView.swift`

Экран выбора языка с:
- Списком доступных языков с флагами
- Текущим выбранным языком
- Предпросмотром для каждого языка
- Мгновенным применением изменений

### 3. Локализованные ключи (LocalizationKey)

Все текстовые строки интерфейса определены в enum `LocalizationKey`:
- Главное меню (информация, продукты, избранное, настройки)
- Настройки (профиль, уведомления, темы, данные)
- Кнопки (изменить, экспорт, готово)
- И многое другое

## Где находится выбор языка

**Настройки → Внешний вид → Язык**

1. Откройте приложение
2. Перейдите в раздел "Настройки" (⚙️)
3. В секции "Внешний вид" нажмите на "Язык"
4. Выберите нужный язык (изменения применяются мгновенно)

## Добавление новых переводов

Для добавления новых локализованных строк:

1. Добавьте новый case в `LocalizationKey`:
```swift
enum LocalizationKey {
    case newKey
    // ...
}
```

2. Добавьте переводы в `russian` и `english` computed properties:
```swift
var russian: String {
    switch self {
    case .newKey: return "Новый текст"
    // ...
    }
}

var english: String {
    switch self {
    case .newKey: return "New text"
    // ...
    }
}
```

3. Используйте в коде:
```swift
Text(localizationManager.localizedString(.newKey))
```

## Добавление нового языка

Для добавления нового языка:

1. Добавьте новый case в `AppLanguage`:
```swift
enum AppLanguage: String, CaseIterable {
    case russian = "ru"
    case english = "en"
    case spanish = "es"  // Новый язык
    
    // ...
}
```

2. Добавьте отображаемое имя и флаг:
```swift
var displayName: String {
    switch self {
    case .spanish: return "Español"
    // ...
    }
}

var icon: String {
    switch self {
    case .spanish: return "🇪🇸"
    // ...
    }
}
```

3. Добавьте переводы во все computed properties в `LocalizationKey`

## Архитектура

```
iOSApp
├── LocalizationManager (StateObject)
│   ├── Хранит выбранный язык
│   └── Предоставляет локализованные строки
│
└── ContentView (получает через EnvironmentObject)
    ├── SettingsView
    │   └── LanguagePickerView
    └── Другие экраны
```

## Технические детали

- **Хранение:** UserDefaults через @AppStorage
- **Распространение:** EnvironmentObject
- **Обновление UI:** ObservableObject с @Published свойствами
- **По умолчанию:** Русский язык

## Локализованные экраны

✅ Главное меню (TabBar/NavigationSplitView)
✅ Настройки
✅ Выбор темы
✅ Выбор языка

## Дальнейшее развитие

Для полной локализации приложения рекомендуется:
1. Добавить локализацию для экранов с продуктами
2. Локализовать названия продуктов и категорий
3. Перевести информационные экраны
4. Добавить локализацию для уведомлений
