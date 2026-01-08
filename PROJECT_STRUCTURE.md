# 📁 Структура iOS проекта

## Обзор

Проект организован по современным стандартам SwiftUI с чёткой структурой папок.

## Дерево проекта

```
iosApp/
├── iosApp/
│   ├── Screens/                    # 📱 Все экраны приложения
│   │   ├── InformationView.swift     # Экран "Информация"
│   │   ├── ProductsView.swift        # Экран "Продукты"
│   │   ├── FavoritesView.swift       # Экран "Избранное"
│   │   ├── SettingsView.swift        # Экран "Настройки"
│   │   └── ThemePickerView.swift     # Модальное окно выбора темы
│   │
│   ├── Managers/                   # 🎛️ Менеджеры и бизнес-логика
│   │   └── ThemeManager.swift        # Управление темами
│   │
│   ├── Extensions/                 # 🔧 Расширения
│   │   └── ColorExtension.swift      # Цветовые константы
│   │
│   ├── Models/                     # 📦 Модели данных
│   │   └── (пусто, готово к использованию)
│   │
│   ├── Assets.xcassets/            # 🎨 Ресурсы
│   │   ├── AppIcon.appiconset/       # Иконка приложения
│   │   └── AccentColor.colorset/     # Акцентный цвет
│   │
│   ├── Preview Content/            # 👁️ Ресурсы для превью
│   │   └── Preview Assets.xcassets/
│   │
│   ├── ContentView.swift           # 🏠 Главный экран с TabView
│   ├── iOSApp.swift               # 🚀 Точка входа приложения
│   └── Info.plist                 # ⚙️ Конфигурация
│
├── iosApp.xcodeproj/              # 📦 Xcode проект
├── README_iOS.md                  # 📖 Документация
├── THEMES_README.md               # 🎨 Документация по темам
├── QUICK_START.md                 # ⚡ Быстрый старт
└── PROJECT_STRUCTURE.md           # 📁 Этот файл
```

## Описание папок

### 📱 Screens/
**Назначение**: Все UI экраны приложения

**Файлы**:
- `InformationView.swift` (86 строк) - Информационные карточки о диабете
- `ProductsView.swift` (157 строк) - База продуктов с ГИ, поиск, фильтры
- `FavoritesView.swift` (119 строк) - Список избранных блюд
- `SettingsView.swift` (350 строк) - Настройки приложения
- `ThemePickerView.swift` (200 строк) - Выбор темы оформления

**Конвенции**:
- Каждый экран - отдельный файл
- Название файла = название View + "View"
- Префикс для вложенных View = имя основного экрана

### 🎛️ Managers/
**Назначение**: Менеджеры состояния и бизнес-логика

**Файлы**:
- `ThemeManager.swift` (45 строк) - ObservableObject для управления темами

**Конвенции**:
- ObservableObject классы
- Singleton паттерн где необходимо
- Название = функция + "Manager"

### 🔧 Extensions/
**Назначение**: Расширения встроенных типов

**Файлы**:
- `ColorExtension.swift` (59 строк) - Кастомные цвета и градиенты

**Конвенции**:
- extension для SwiftUI и Foundation типов
- Название = тип + "Extension"
- Только вспомогательные функции

### 📦 Models/
**Назначение**: Модели данных

**Состояние**: Готово к использованию

**Планируемые модели**:
- `User.swift` - Модель пользователя
- `Product.swift` - Модель продукта (сейчас inline в ProductsView)
- `FavoriteItem.swift` - Модель избранного (сейчас inline в FavoritesView)
- `MealRecord.swift` - Запись приёма пищи
- `GlucoseRecord.swift` - Запись уровня глюкозы

### 🎨 Assets.xcassets/
**Назначение**: Графические ресурсы

**Содержимое**:
- Иконка приложения (разные размеры)
- Цветовые наборы
- Изображения (если потребуются)

## Корневые файлы

### ContentView.swift
**Назначение**: Главный контейнер с TabView  
**Содержит**: Навигацию между 4 экранами  
**Размер**: 38 строк

### iOSApp.swift
**Назначение**: @main точка входа  
**Содержит**: WindowGroup, ThemeManager, preferredColorScheme  
**Размер**: 14 строк

### Info.plist
**Назначение**: Конфигурация приложения  
**Содержит**: Настройки iOS

## Навигация в проекте

### Как найти нужный файл

```
Главный экран          → ContentView.swift
Экраны приложения      → Screens/*.swift
Управление состоянием  → Managers/*.swift
Цвета и стили         → Extensions/*.swift
Модели данных         → Models/*.swift
Ресурсы               → Assets.xcassets/
```

### Связи между файлами

```
iOSApp.swift
    ↓ создаёт ThemeManager
    ↓ оборачивает ContentView
    
ContentView.swift
    ↓ TabView с 4 экранами
    ├→ InformationView
    ├→ ProductsView
    ├→ FavoritesView
    └→ SettingsView
            ↓ открывает
            ThemePickerView
                ↓ использует
                ThemeManager
```

## Соглашения по коду

### Именование файлов
- **Экраны**: `NameView.swift` (например, `ProductsView.swift`)
- **Менеджеры**: `NameManager.swift` (например, `ThemeManager.swift`)
- **Расширения**: `TypeExtension.swift` (например, `ColorExtension.swift`)
- **Модели**: `ModelName.swift` (например, `Product.swift`)

### Структура файла
```swift
// 1. Imports
import SwiftUI

// 2. Main View/Model/Manager
struct MyView: View {
    // State
    @State private var isActive = false
    
    // Body
    var body: some View {
        // UI
    }
}

// 3. Supporting Views (если нужны)
struct MySubView: View { }

// 4. Preview
#Preview {
    MyView()
}
```

### Комментарии
```swift
// MARK: - Section Name
// TODO: Description
// FIXME: Description
```

## Размеры файлов

| Файл | Строк | Сложность |
|------|-------|-----------|
| iOSApp.swift | 14 | Простой |
| ContentView.swift | 38 | Простой |
| ThemeManager.swift | 45 | Средний |
| ColorExtension.swift | 59 | Простой |
| InformationView.swift | 86 | Средний |
| FavoritesView.swift | 119 | Средний |
| ProductsView.swift | 157 | Сложный |
| ThemePickerView.swift | 200 | Сложный |
| SettingsView.swift | 350 | Сложный |

## Статистика проекта

- **Всего Swift файлов**: 9
- **Всего строк кода**: ~1,068
- **Экраны**: 5
- **Менеджеры**: 1
- **Расширения**: 1
- **Модели**: 0 (готово к добавлению)

## Рекомендации по добавлению нового кода

### Новый экран
```
1. Создать файл в Screens/
2. Импортировать SwiftUI
3. Создать struct View
4. Добавить в ContentView если нужно
```

### Новая модель
```
1. Создать файл в Models/
2. Сделать Identifiable если для List
3. Сделать Codable если для сохранения
```

### Новый менеджер
```
1. Создать файл в Managers/
2. Наследовать ObservableObject
3. Использовать @Published для состояния
4. Добавить в iOSApp если глобальный
```

## Зависимости

### Фреймворки
- SwiftUI (UI)
- Foundation (Базовые типы)
- Combine (Reactive programming)

### Внешние зависимости
Нет (100% нативный код)

## Версионирование

- **Текущая версия**: 1.0.0
- **iOS Target**: 17.0+
- **Xcode**: 15.0+

## Дальнейшее развитие

### Возможные новые папки:

```
iosApp/
├── ViewModels/         # MVVM ViewModels
├── Services/           # API, Database сервисы
├── Utils/              # Утилиты
├── Constants/          # Константы
└── Networking/         # Сетевой слой
```

### Возможные новые экраны:

```
Screens/
├── DiaryView.swift           # Дневник питания
├── GlucoseTrackingView.swift # Отслеживание глюкозы
├── RecipesView.swift         # Рецепты
├── StatisticsView.swift      # Статистика
└── OnboardingView.swift      # Онбординг
```

## Поддержка

Вопросы по структуре проекта: support@diabetdiet.com

---

**Последнее обновление**: 02.01.2026  
**Версия документа**: 1.0
