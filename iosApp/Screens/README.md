# 📱 Screens - Экраны приложения

Эта папка содержит все UI экраны приложения "Диабет и Диета".

## Файлы

### InformationView.swift
**Назначение**: Информационный экран о диабете  
**Содержит**:
- Карточки с информацией
- О диабете 2 типа
- Питание и ГИ
- Физическая активность
- Контроль уровня сахара

**Компоненты**:
- `InformationView` - основной экран
- `InfoCard` - переиспользуемая карточка

### ProductsView.swift
**Назначение**: База продуктов с гликемическим индексом  
**Содержит**:
- 12 продуктов с описанием
- Поиск по названию
- Фильтрация по категориям
- Цветовая индикация ГИ

**Компоненты**:
- `Product` - модель продукта
- `ProductsView` - основной экран
- `CategoryButton` - кнопка категории
- `ProductRow` - строка продукта

### FavoritesView.swift
**Назначение**: Список избранных продуктов и блюд  
**Содержит**:
- Список избранного
- Удаление свайпом
- Пустое состояние
- Иконки по типу приёма пищи

**Компоненты**:
- `FavoriteItem` - модель избранного
- `FavoritesView` - основной экран
- `FavoriteRow` - строка избранного
- `EmptyFavoritesView` - пустое состояние

### SettingsView.swift
**Назначение**: Экран настроек приложения  
**Содержит**:
- Профиль пользователя
- Личные данные
- Данные о здоровье
- Уведомления
- Выбор темы
- Экспорт данных
- О приложении

**Компоненты**:
- `SettingsView` - основной экран
- `SettingsRow` - строка настройки
- `PersonalDataView` - личные данные
- `HealthDataView` - данные о здоровье
- `ExportDataView` - экспорт данных
- `AboutView` - о приложении
- `PrivacyView` - конфиденциальность

### ThemePickerView.swift
**Назначение**: Модальное окно выбора темы  
**Содержит**:
- Список тем (Светлая/Тёмная/Системная)
- Описание каждой темы
- Визуальное превью
- Текущий выбор

**Компоненты**:
- `ThemePickerView` - основной экран
- `ThemeOptionRow` - строка выбора темы
- `ThemePreviewCard` - превью темы

## Использование

### Импорт экрана
```swift
import SwiftUI

// В ContentView или другом месте
NavigationLink(destination: InformationView()) {
    Text("Информация")
}
```

### Добавление в TabView
```swift
TabView {
    InformationView()
        .tabItem {
            Label("Информация", systemImage: "info.circle.fill")
        }
}
```

## Конвенции

### Структура View файла
```swift
import SwiftUI

// Модели (если inline)
struct MyModel: Identifiable {
    let id = UUID()
    // properties
}

// Основной View
struct MyView: View {
    // State
    @State private var items = [MyModel]()
    
    // Body
    var body: some View {
        NavigationView {
            List(items) { item in
                MyRow(item: item)
            }
            .navigationTitle("Заголовок")
        }
    }
}

// Вспомогательные Views
struct MyRow: View {
    let item: MyModel
    
    var body: some View {
        Text(item.name)
    }
}

// Preview
#Preview {
    MyView()
}
```

### Правила именования
- Основной View: `ScreenNameView`
- Вложенный View: `ScreenNameComponentView` или просто `ComponentView`
- Модели inline: без суффикса (например, `Product`, `FavoriteItem`)

### State Management
```swift
// Локальное состояние
@State private var isExpanded = false

// Глобальное состояние
@EnvironmentObject var themeManager: ThemeManager

// Привязка
@Binding var selectedItem: Item?
```

## Навигация

### Типы навигации в проекте

1. **TabView** (ContentView.swift)
   - Главная навигация между экранами
   - 4 вкладки внизу

2. **NavigationView** (в каждом экране)
   - Навигация внутри экрана
   - Заголовок и кнопки

3. **Sheet** (модальные окна)
   - ThemePickerView в SettingsView
   - Полноэкранное модальное окно

4. **NavigationLink** (переходы)
   - Детальные экраны в Settings
   - Drill-down навигация

## Примеры

### Простой экран
```swift
import SwiftUI

struct SimpleView: View {
    var body: some View {
        NavigationView {
            Text("Привет!")
                .navigationTitle("Простой экран")
        }
    }
}
```

### Экран со списком
```swift
import SwiftUI

struct ListScreenView: View {
    @State private var items = ["Один", "Два", "Три"]
    
    var body: some View {
        NavigationView {
            List(items, id: \.self) { item in
                Text(item)
            }
            .navigationTitle("Список")
        }
    }
}
```

### Экран с поиском
```swift
import SwiftUI

struct SearchScreenView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            List {
                // content
            }
            .searchable(text: $searchText)
            .navigationTitle("Поиск")
        }
    }
}
```

## Best Practices

### ✅ Хорошо
- Один экран = один файл
- Переиспользуемые компоненты выносить в отдельные Views
- Использовать preview для разработки
- Адаптивные цвета (Color.primary, .secondary)
- NavigationView для каждого экрана в TabView

### ❌ Избегать
- Большие файлы (> 500 строк)
- Дублирование кода
- Хардкод цветов (использовать Color.cardBackground)
- Отсутствие preview
- Inline styles (выносить в Extension)

## Тестирование

### Preview
```swift
#Preview {
    MyView()
        .environmentObject(ThemeManager())
}
```

### Разные состояния
```swift
#Preview("Пустой список") {
    MyView(items: [])
}

#Preview("С данными") {
    MyView(items: mockData)
}
```

## Поддержка тем

Все экраны адаптированы для светлой и тёмной темы:

```swift
// Используйте адаптивные цвета
.background(Color.cardBackground)
.foregroundColor(.primaryText)

// Вместо хардкода
.background(Color.white)  // ❌
.foregroundColor(.black)  // ❌
```

## Будущие экраны

Планируемые новые экраны:

- `DiaryView.swift` - Дневник питания
- `GlucoseTrackingView.swift` - Мониторинг глюкозы
- `RecipesView.swift` - Рецепты
- `StatisticsView.swift` - Графики и статистика
- `ProfileView.swift` - Расширенный профиль

---

Вопросы? Смотрите основной README.md в корне проекта.
