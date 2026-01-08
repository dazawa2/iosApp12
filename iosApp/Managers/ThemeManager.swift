import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case light = "light"
    case dark = "dark"
    case system = "system"
    
    var id: String { self.rawValue }
    
    func displayName(localizationManager: LocalizationManager) -> String {
        switch self {
        case .light:
            return localizationManager.localizedString(.lightTheme)
        case .dark:
            return localizationManager.localizedString(.darkTheme)
        case .system:
            return localizationManager.localizedString(.systemTheme)
        }
    }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return nil
        }
    }
    
    var icon: String {
        switch self {
        case .light:
            return "sun.max.fill"
        case .dark:
            return "moon.fill"
        case .system:
            return "circle.lefthalf.filled"
        }
    }
}

class ThemeManager: ObservableObject {
    @AppStorage("selectedTheme") var selectedTheme: String = "system"
    
    var currentTheme: AppTheme {
        AppTheme(rawValue: selectedTheme) ?? .system
    }
    
    var colorScheme: ColorScheme? {
        currentTheme.colorScheme
    }
    
    func setTheme(_ theme: AppTheme) {
        selectedTheme = theme.rawValue
    }
}
