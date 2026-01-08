import SwiftUI

enum AppLanguage: String, CaseIterable {
    case russian = "ru"
    case english = "en"
    
    var displayName: String {
        switch self {
        case .russian:
            return "Русский"
        case .english:
            return "English"
        }
    }
    
    var nativeName: String {
        switch self {
        case .russian:
            return "Русский"
        case .english:
            return "English"
        }
    }
    
    var icon: String {
        switch self {
        case .russian:
            return "🇷🇺"
        case .english:
            return "🇬🇧"
        }
    }
}

class LocalizationManager: ObservableObject {
    @AppStorage("selectedLanguage") var selectedLanguage: String = AppLanguage.russian.rawValue
    
    var currentLanguage: AppLanguage {
        AppLanguage(rawValue: selectedLanguage) ?? .russian
    }
    
    func setLanguage(_ language: AppLanguage) {
        selectedLanguage = language.rawValue
        // Принудительно обновляем UI
        objectWillChange.send()
    }
    
    // Словарь локализованных строк
    func localizedString(_ key: LocalizationKey) -> String {
        switch currentLanguage {
        case .russian:
            return key.russian
        case .english:
            return key.english
        }
    }
}

enum LocalizationKey {
    // Главное меню
    case information
    case products
    case favorites
    case settings
    
    // Настройки
    case settingsTitle
    case profile
    case personalData
    case personalDataSubtitle
    case healthData
    case healthDataSubtitle
    case notifications
    case notificationsSubtitle
    case reminders
    case remindersSubtitle
    case appearance
    case themeSettings
    case language
    case languageSubtitle
    case dataSection
    case exportData
    case exportDataSubtitle
    case clearCache
    case clearCacheSubtitle
    case aboutSection
    case aboutApp
    case aboutAppSubtitle
    case privacy
    case privacySubtitle
    case help
    case helpSubtitle
    
    // Кнопки
    case change
    case export
    case done
    case search
    
    // Темы
    case lightTheme
    case darkTheme
    case systemTheme
    
    // InformationView
    case aboutProgram
    case aboutProgramText1
    case aboutProgramText2
    case breadUnits
    case breadUnitsFormula
    case breadUnitsDescription
    case breadUnitsExample
    case individualApproach
    case individualApproachTitle
    case individualApproachText1
    case individualApproachText2
    case carbProducts
    case carbProductsTitle
    case carbProductsText
    case carbProduct1
    case carbProduct2
    case carbProduct3
    case carbProduct4
    case carbProduct5
    case carbProduct6
    case carbProduct7
    case importantToKnow
    case importantToKnowTitle
    case importantToKnowText1
    case importantToKnowText2
    case balancedNutrition
    case balancedNutritionTitle
    case balancedNutritionText1
    case balancedNutritionText2
    case sources
    case sourcesText
    
    // ProductsView
    case productsTitle
    case searchCategories
    case dairyProducts
    case dairyProductsDesc
    case bakeryProducts
    case bakeryProductsDesc
    case grainsCereals
    case grainsCerealsDesc
    case vegetables
    case vegetablesDesc
    case fruits
    case fruitsDesc
    case nuts
    case nutsDesc
    case beverages
    case beveragesDesc
    case confectionery
    case confectioneryDesc
    case alcohol
    case alcoholDesc
    case lowGIProducts
    case lowGIProductsDesc
    case calories
    case caloriesDesc
    
    // FavoritesView
    case favoritesTitle
    case favoritesEmpty
    case favoritesEmptyDesc
    case breakfast
    case lunch
    case dinner
    case snack
    
    // Settings detail views
    case basicInfo
    case diabetesType
    case name
    case age
    case weight
    case height
    case type
    case type1
    case type2
    case gestational
    case targetGlucose
    case fasting
    case afterMeal
    case exportTitle
    case exportDescription
    case exportButton
    case aboutTitle
    case aboutDescription
    case developer
    case developerInfo
    case privacyTitle
    case privacyDescription
    case dataSecurity
    case dataSecurityText
    case contacts
    case contactsText
    case version
    case menu
    case selectSection
    case user
    case diabetes
    
    // DairyProductsView
    case dairyProductsTitle
    case searchProducts
    case found
    case types
    case milk
    case dairyProductsCategory
    case iceCream
    case giLow
    case giMedium
    case giHigh
    case gi
    case breadUnit
    
    var russian: String {
        switch self {
        // Главное меню
        case .information: return "Информация"
        case .products: return "Продукты"
        case .favorites: return "Избранное"
        case .settings: return "Настройки"
        
        // Настройки
        case .settingsTitle: return "Настройки"
        case .profile: return "Профиль"
        case .personalData: return "Личные данные"
        case .personalDataSubtitle: return "Имя, возраст, вес"
        case .healthData: return "Данные о здоровье"
        case .healthDataSubtitle: return "Целевые показатели глюкозы"
        case .notifications: return "Уведомления"
        case .notificationsSubtitle: return "Включить уведомления"
        case .reminders: return "Напоминания"
        case .remindersSubtitle: return "О приёме пищи и измерениях"
        case .appearance: return "Внешний вид"
        case .themeSettings: return "Тема оформления"
        case .language: return "Язык"
        case .languageSubtitle: return "Выбор языка интерфейса"
        case .dataSection: return "Данные"
        case .exportData: return "Экспорт данных"
        case .exportDataSubtitle: return "Сохранить историю"
        case .clearCache: return "Очистить кэш"
        case .clearCacheSubtitle: return "Освободить место"
        case .aboutSection: return "О приложении"
        case .aboutApp: return "О приложении"
        case .aboutAppSubtitle: return "Версия 1.0.0"
        case .privacy: return "Конфиденциальность"
        case .privacySubtitle: return "Политика и условия"
        case .help: return "Помощь"
        case .helpSubtitle: return "FAQ и поддержка"
        
        // Кнопки
        case .change: return "Изменить"
        case .export: return "Экспортировать"
        case .done: return "Готово"
        case .search: return "Поиск..."
        
        // Темы
        case .lightTheme: return "Светлая"
        case .darkTheme: return "Тёмная"
        case .systemTheme: return "Системная"
        
        // InformationView
        case .aboutProgram: return "О программе"
        case .aboutProgramText1: return "Данная памятка призвана помочь Вам как можно больше узнать о диабете, чтобы справиться с Вашим заболеванием. Это не означает, что она может заменить собой консультацию у специалиста."
        case .aboutProgramText2: return "Здесь содержится материал, который поможет Вам самостоятельно контролировать заболевание. Введение инсулина является той основой, которая позволяет добиться нор��ального образа жизни насколько это возможно и предотвратить развитие осложнений, обеспечивая должный контроль вашего заболевания."
        case .breadUnits: return "Хлебные единицы"
        case .breadUnitsFormula: return "10-12 г углеводов"
        case .breadUnitsDescription: return "Обычно в начале лечения инсулином, на каждую хлебную единицу (10 г углеводов) вводится **1 единица инсулина короткого действия**."
        case .breadUnitsExample: return "Пример: если Вы хотите съесть два небольших яблока, Вам следует ввести две единицы инсулина короткого действия"
        case .individualApproach: return "Индивидуальный подход"
        case .individualApproachTitle: return "Индивидуальный подход"
        case .individualApproachText1: return "У каждого человека потребности в инсулине строго индивидуальны, поэтому Вы должны обсудить все эти вопросы со специалистом по диабету."
        case .individualApproachText2: return "Далее Вы узнаете, какое количество того или иного продукта соответствует 1 хлебной единице. Вам остается только научиться оценивать их количество в конкретной порции и вводить соответствующую дозу инсулина перед их потреблением."
        case .carbProducts: return "Продукты с углеводами"
        case .carbProductsTitle: return "Продукты, повышающие сахар"
        case .carbProductsText: return "Поэтому Вам необходимо знать какие продукты могут вызывать повышение уровня сахара в крови, а также научиться оценивать возможное его повышение. К данной категории продуктов с высоким содержанием углеводов относятся:"
        case .carbProduct1: return "Все сорта хлеба, рис, макаронные изделия, овсяные хлопья и другие крупы"
        case .carbProduct2: return "Картофель, сладкая кукуруза"
        case .carbProduct3: return "Молоко и жидкие молочные продукты"
        case .carbProduct4: return "Все виды фруктов, также сухофрукты"
        case .carbProduct5: return "Глюкоза и сахароза в любой форме, напитки, содержащие сахарозу (сахар)"
        case .carbProduct6: return "Выпечка, шоколад, конфеты"
        case .carbProduct7: return "Джем, мармелад, мед"
        case .importantToKnow: return "Важно знать!"
        case .importantToKnowTitle: return "Важно знать!"
        case .importantToKnowText1: return "**Только углеводы способны вызывать повышение уровня сахара в крови.**"
        case .importantToKnowText2: return "При потреблении жира, белка или продуктов, которые содержат преимущественно воду, уровень сахара в крови не увеличивается."
        case .balancedNutrition: return "Сбалансированное питание"
        case .balancedNutritionTitle: return "Сбалансированное питание"
        case .balancedNutritionText1: return "При потреблении углеводов одновременно с большим количеством жиров или пищевых волокон пищеварение замедляется."
        case .balancedNutritionText2: return "**Поэтому необходимо придерживаться здорового, сбалансированного питания.**"
        case .sources: return "Источники информации"
        case .sourcesText: return "В программе «Диабет и диета» были использованы материалы научного эндокринологического центра \"Росмедтехнологии\" и частично сайта diabet-calc.ru"
        
        // ProductsView
        case .productsTitle: return "Продукты"
        case .searchCategories: return "Поиск по категориям..."
        case .dairyProducts: return "Молочные продукты"
        case .dairyProductsDesc: return "Молоко, йогурт, сыр, мороженое"
        case .bakeryProducts: return "Хлебобулочные изделия"
        case .bakeryProductsDesc: return "Хлеб, батон, булочки, выпечка"
        case .grainsCereals: return "Крупы, злаки"
        case .grainsCerealsDesc: return "Гречка, рис, овсянка, киноа"
        case .vegetables: return "Овощи, бобовые, корнеплоды"
        case .vegetablesDesc: return "Помидоры, огурцы, фасоль, картофель"
        case .fruits: return "Фрукты, ягоды"
        case .fruitsDesc: return "Яблоки, бананы, клубника, черника"
        case .nuts: return "Орехи, сухофрукты, семена"
        case .nutsDesc: return "Миндаль, изюм, семена чиа, кунжут"
        case .beverages: return "Безалкогольные напитки"
        case .beveragesDesc: return "Вода, соки, чай, кофе"
        case .confectionery: return "Кондитерские изделия"
        case .confectioneryDesc: return "Торты, конфеты, печенье, шоколад"
        case .alcohol: return "Спиртные напитки"
        case .alcoholDesc: return "Вино, пиво, крепкий алкоголь"
        case .lowGIProducts: return "Продукты, не повышающие сахар"
        case .lowGIProductsDesc: return "Продукты с низким гликемическим индексом"
        case .calories: return "Калории"
        case .caloriesDesc: return "Калорийность и энергетическая ценность"
        
        // FavoritesView
        case .favoritesTitle: return "Избранное"
        case .favoritesEmpty: return "Избранное пусто"
        case .favoritesEmptyDesc: return "Добавляйте продукты и рецепты\nв избранное для быстрого доступа"
        case .breakfast: return "Завтрак"
        case .lunch: return "Обед"
        case .dinner: return "Ужин"
        case .snack: return "Перек��с"
        
        // Settings detail views
        case .basicInfo: return "Основная информация"
        case .diabetesType: return "Тип диабета"
        case .name: return "Имя"
        case .age: return "Возраст"
        case .weight: return "Вес, кг"
        case .height: return "Рост, см"
        case .type: return "Тип"
        case .type1: return "Тип 1"
        case .type2: return "Тип 2"
        case .gestational: return "Гестационный"
        case .targetGlucose: return "Целевые показатели глюкозы"
        case .fasting: return "Натощак"
        case .afterMeal: return "После еды"
        case .exportTitle: return "Экспорт данных"
        case .exportDescription: return "Сохраните историю измерений и приёмов пищи"
        case .exportButton: return "Экспортировать"
        case .aboutTitle: return "Диабет и Диета"
        case .aboutDescription: return "Приложение предназначено для людей с сахарным диабетом 2 типа. Оно помогает контролировать питание, отслеживать гликемический индекс продуктов и вести здоровый образ жизни."
        case .developer: return "Разработчик"
        case .developerInfo: return "© 2026 Диабет и Диета"
        case .privacyTitle: return "Политика конфиденциальности"
        case .privacyDescription: return "Ваши данные хранятся локально на устройстве и не передаются третьим лицам."
        case .dataSecurity: return "Безопасность данных"
        case .dataSecurityText: return "Все медицинские данные зашифрованы и защищены. Мы не собираем персональную информацию без вашего согласия."
        case .contacts: return "Контакты"
        case .contactsText: return "Для вопросов и предложений: support@diabetdiet.com"
        case .version: return "Версия 1.0.0"
        case .menu: return "Меню"
        case .selectSection: return "Выберите раздел"
        case .user: return "Пользователь"
        case .diabetes: return "Диабет"
        
        // DairyProductsView
        case .dairyProductsTitle: return "Молочные продукты"
        case .searchProducts: return "Поиск продуктов..."
        case .found: return "Найдено:"
        case .types: return "видов"
        case .milk: return "Молоко"
        case .dairyProductsCategory: return "Молочные продукты"
        case .iceCream: return "Мороженое"
        case .giLow: return "Низкий"
        case .giMedium: return "Средний"
        case .giHigh: return "Высокий"
        case .gi: return "ГИ"
        case .breadUnit: return "ХЕ"
        }
    }
    
    var english: String {
        switch self {
        // Main menu
        case .information: return "Information"
        case .products: return "Products"
        case .favorites: return "Favorites"
        case .settings: return "Settings"
        
        // Settings
        case .settingsTitle: return "Settings"
        case .profile: return "Profile"
        case .personalData: return "Personal Data"
        case .personalDataSubtitle: return "Name, age, weight"
        case .healthData: return "Health Data"
        case .healthDataSubtitle: return "Target glucose levels"
        case .notifications: return "Notifications"
        case .notificationsSubtitle: return "Enable notifications"
        case .reminders: return "Reminders"
        case .remindersSubtitle: return "About meals and measurements"
        case .appearance: return "Appearance"
        case .themeSettings: return "Theme"
        case .language: return "Language"
        case .languageSubtitle: return "Interface language"
        case .dataSection: return "Data"
        case .exportData: return "Export Data"
        case .exportDataSubtitle: return "Save history"
        case .clearCache: return "Clear Cache"
        case .clearCacheSubtitle: return "Free up space"
        case .aboutSection: return "About"
        case .aboutApp: return "About App"
        case .aboutAppSubtitle: return "Version 1.0.0"
        case .privacy: return "Privacy"
        case .privacySubtitle: return "Policy and terms"
        case .help: return "Help"
        case .helpSubtitle: return "FAQ and support"
        
        // Buttons
        case .change: return "Change"
        case .export: return "Export"
        case .done: return "Done"
        case .search: return "Search..."
        
        // Themes
        case .lightTheme: return "Light"
        case .darkTheme: return "Dark"
        case .systemTheme: return "System"
        
        // InformationView
        case .aboutProgram: return "About the Program"
        case .aboutProgramText1: return "This guide is designed to help you learn as much as possible about diabetes to manage your condition. This does not mean that it can replace consultation with a specialist."
        case .aboutProgramText2: return "Here you will find material that will help you independently control the disease. Insulin administration is the foundation that allows you to achieve a normal lifestyle as much as possible and prevent complications by ensuring proper control of your condition."
        case .breadUnits: return "Bread Units"
        case .breadUnitsFormula: return "10-12 g of carbohydrates"
        case .breadUnitsDescription: return "Usually at the beginning of insulin treatment, **1 unit of short-acting insulin** is administered for each bread unit (10 g of carbohydrates)."
        case .breadUnitsExample: return "Example: if you want to eat two small apples, you should administer two units of short-acting insulin"
        case .individualApproach: return "Individual Approach"
        case .individualApproachTitle: return "Individual Approach"
        case .individualApproachText1: return "Each person's insulin needs are strictly individual, so you should discuss all these issues with a diabetes specialist."
        case .individualApproachText2: return "Next, you will learn what amount of a particular product corresponds to 1 bread unit. You just need to learn to estimate their quantity in a specific portion and administer the appropriate dose of insulin before consuming them."
        case .carbProducts: return "Carbohydrate Products"
        case .carbProductsTitle: return "Sugar-Raising Products"
        case .carbProductsText: return "Therefore, you need to know which foods can cause an increase in blood sugar levels, and also learn to assess its possible increase. This category of high-carb products includes:"
        case .carbProduct1: return "All types of bread, rice, pasta, oatmeal and other cereals"
        case .carbProduct2: return "Potatoes, sweet corn"
        case .carbProduct3: return "Milk and liquid dairy products"
        case .carbProduct4: return "All types of fruits, including dried fruits"
        case .carbProduct5: return "Glucose and sucrose in any form, beverages containing sucrose (sugar)"
        case .carbProduct6: return "Pastries, chocolate, candies"
        case .carbProduct7: return "Jam, marmalade, honey"
        case .importantToKnow: return "Important to Know!"
        case .importantToKnowTitle: return "Important to Know!"
        case .importantToKnowText1: return "**Only carbohydrates can cause an increase in blood sugar levels.**"
        case .importantToKnowText2: return "When consuming fat, protein, or foods that contain mainly water, blood sugar levels do not increase."
        case .balancedNutrition: return "Balanced Nutrition"
        case .balancedNutritionTitle: return "Balanced Nutrition"
        case .balancedNutritionText1: return "When consuming carbohydrates along with large amounts of fat or dietary fiber, digestion slows down."
        case .balancedNutritionText2: return "**Therefore, it is necessary to maintain a healthy, balanced diet.**"
        case .sources: return "Information Sources"
        case .sourcesText: return "The \"Diabetes and Diet\" program used materials from the Scientific Endocrinology Center \"Rosmedtechnologies\" and partially from the website diabet-calc.ru"
        
        // ProductsView
        case .productsTitle: return "Products"
        case .searchCategories: return "Search categories..."
        case .dairyProducts: return "Dairy Products"
        case .dairyProductsDesc: return "Milk, yogurt, cheese, ice cream"
        case .bakeryProducts: return "Bakery Products"
        case .bakeryProductsDesc: return "Bread, loaf, buns, pastries"
        case .grainsCereals: return "Grains, Cereals"
        case .grainsCerealsDesc: return "Buckwheat, rice, oatmeal, quinoa"
        case .vegetables: return "Vegetables, Legumes, Root Vegetables"
        case .vegetablesDesc: return "Tomatoes, cucumbers, beans, potatoes"
        case .fruits: return "Fruits, Berries"
        case .fruitsDesc: return "Apples, bananas, strawberries, blueberries"
        case .nuts: return "Nuts, Dried Fruits, Seeds"
        case .nutsDesc: return "Almonds, raisins, chia seeds, sesame"
        case .beverages: return "Non-Alcoholic Beverages"
        case .beveragesDesc: return "Water, juices, tea, coffee"
        case .confectionery: return "Confectionery"
        case .confectioneryDesc: return "Cakes, candies, cookies, chocolate"
        case .alcohol: return "Alcoholic Beverages"
        case .alcoholDesc: return "Wine, beer, spirits"
        case .lowGIProducts: return "Low GI Products"
        case .lowGIProductsDesc: return "Products with low glycemic index"
        case .calories: return "Calories"
        case .caloriesDesc: return "Caloric and energy value"
        
        // FavoritesView
        case .favoritesTitle: return "Favorites"
        case .favoritesEmpty: return "Favorites is empty"
        case .favoritesEmptyDesc: return "Add products and recipes\nto favorites for quick access"
        case .breakfast: return "Breakfast"
        case .lunch: return "Lunch"
        case .dinner: return "Dinner"
        case .snack: return "Snack"
        
        // Settings detail views
        case .basicInfo: return "Basic Information"
        case .diabetesType: return "Diabetes Type"
        case .name: return "Name"
        case .age: return "Age"
        case .weight: return "Weight, kg"
        case .height: return "Height, cm"
        case .type: return "Type"
        case .type1: return "Type 1"
        case .type2: return "Type 2"
        case .gestational: return "Gestational"
        case .targetGlucose: return "Target glucose levels"
        case .fasting: return "Fasting"
        case .afterMeal: return "After meal"
        case .exportTitle: return "Export Data"
        case .exportDescription: return "Save measurement and meal history"
        case .exportButton: return "Export"
        case .aboutTitle: return "Diabetes and Diet"
        case .aboutDescription: return "The app is designed for people with type 2 diabetes. It helps control nutrition, track the glycemic index of products and maintain a healthy lifestyle."
        case .developer: return "Developer"
        case .developerInfo: return "© 2026 Diabetes and Diet"
        case .privacyTitle: return "Privacy Policy"
        case .privacyDescription: return "Your data is stored locally on the device and is not shared with third parties."
        case .dataSecurity: return "Data Security"
        case .dataSecurityText: return "All medical data is encrypted and protected. We do not collect personal information without your consent."
        case .contacts: return "Contacts"
        case .contactsText: return "For questions and suggestions: support@diabetdiet.com"
        case .version: return "Version 1.0.0"
        case .menu: return "Menu"
        case .selectSection: return "Select section"
        case .user: return "User"
        case .diabetes: return "Diabetes"
        
        // DairyProductsView
        case .dairyProductsTitle: return "Dairy Products"
        case .searchProducts: return "Search products..."
        case .found: return "Found:"
        case .types: return "types"
        case .milk: return "Milk"
        case .dairyProductsCategory: return "Dairy Products"
        case .iceCream: return "Ice Cream"
        case .giLow: return "Low"
        case .giMedium: return "Medium"
        case .giHigh: return "High"
        case .gi: return "GI"
        case .breadUnit: return "BU"
        }
    }
}
