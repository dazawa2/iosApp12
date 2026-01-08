import SwiftUI

struct ThemePickerView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var localizationManager: LocalizationManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(AppTheme.allCases) { theme in
                        ThemeOptionRow(
                            theme: theme,
                            isSelected: themeManager.currentTheme == theme,
                            localizationManager: localizationManager
                        ) {
                            withAnimation {
                                themeManager.setTheme(theme)
                            }
                        }
                    }
                } header: {
                    Text(localizationManager.currentLanguage == .russian 
                         ? "Выберите тему оформления" 
                         : "Select theme")
                } footer: {
                    Text(localizationManager.currentLanguage == .russian
                         ? "Системная тема будет автоматически меняться в зависимости от настроек вашего устройства."
                         : "System theme will automatically change based on your device settings.")
                        .font(.caption)
                }
                
                // Превью тем
                Section {
                    VStack(spacing: 16) {
                        ThemePreviewCard(theme: .light, localizationManager: localizationManager)
                        ThemePreviewCard(theme: .dark, localizationManager: localizationManager)
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text(localizationManager.currentLanguage == .russian 
                         ? "Предпросмотр" 
                         : "Preview")
                }
            }
            .navigationTitle(localizationManager.localizedString(.themeSettings))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(localizationManager.localizedString(.done)) {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct ThemeOptionRow: View {
    let theme: AppTheme
    let isSelected: Bool
    let localizationManager: LocalizationManager
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Иконка темы
                ZStack {
                    Circle()
                        .fill(themeColor)
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: theme.icon)
                        .font(.title3)
                        .foregroundColor(.white)
                }
                
                // Информация
                VStack(alignment: .leading, spacing: 4) {
                    Text(theme.displayName(localizationManager: localizationManager))
                        .font(.body)
                        .fontWeight(isSelected ? .semibold : .regular)
                        .foregroundColor(.primary)
                    
                    Text(themeDescription)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Чекмарк
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
            }
            .padding(.vertical, 4)
        }
    }
    
    private var themeColor: Color {
        switch theme {
        case .light:
            return .orange
        case .dark:
            return .indigo
        case .system:
            return .blue
        }
    }
    
    private var themeDescription: String {
        let isRussian = localizationManager.currentLanguage == .russian
        switch theme {
        case .light:
            return isRussian ? "Классический светлый дизайн" : "Classic light design"
        case .dark:
            return isRussian ? "Приятная тёмная тема для глаз" : "Pleasant dark theme"
        case .system:
            return isRussian ? "Следует настройкам системы" : "Follows system settings"
        }
    }
}

struct ThemePreviewCard: View {
    let theme: AppTheme
    let localizationManager: LocalizationManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Заголовок
            HStack {
                Text(theme.displayName(localizationManager: localizationManager) + (localizationManager.currentLanguage == .russian ? " тема" : " theme"))
                    .font(.headline)
                    .foregroundColor(theme == .dark ? .white : .black)
                
                Spacer()
                
                Image(systemName: theme.icon)
                    .foregroundColor(theme == .dark ? .white : .black)
            }
            
            // Превью UI элементов
            VStack(spacing: 8) {
                // Карточка
                HStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(theme == .dark ? Color(white: 0.2) : Color(white: 0.95))
                        .frame(height: 60)
                        .overlay(
                            HStack {
                                Circle()
                                    .fill(theme == .dark ? Color(white: 0.3) : Color(white: 0.85))
                                    .frame(width: 40, height: 40)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(theme == .dark ? Color(white: 0.7) : Color(white: 0.3))
                                        .frame(width: 100, height: 8)
                                    
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(theme == .dark ? Color(white: 0.5) : Color(white: 0.5))
                                        .frame(width: 60, height: 6)
                                }
                                
                                Spacer()
                            }
                            .padding(.horizontal, 12)
                        )
                }
                
                // Кнопки
                HStack(spacing: 8) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.blue)
                        .frame(height: 36)
                        .overlay(
                            Text(localizationManager.currentLanguage == .russian ? "Кнопка" : "Button")
                                .font(.caption)
                                .foregroundColor(.white)
                        )
                    
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(Color.blue, lineWidth: 1)
                        .frame(height: 36)
                        .overlay(
                            Text(localizationManager.currentLanguage == .russian ? "Кнопка" : "Button")
                                .font(.caption)
                                .foregroundColor(.blue)
                        )
                }
            }
        }
        .padding()
        .background(theme == .dark ? Color.black : Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(theme == .dark ? Color(white: 0.3) : Color(white: 0.9), lineWidth: 1)
        )
    }
}

#Preview {
    ThemePickerView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}
