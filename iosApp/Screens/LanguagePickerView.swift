import SwiftUI

struct LanguagePickerView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(AppLanguage.allCases, id: \.self) { language in
                        LanguageOptionRow(
                            language: language,
                            isSelected: localizationManager.currentLanguage == language
                        ) {
                            withAnimation {
                                localizationManager.setLanguage(language)
                            }
                        }
                    }
                } header: {
                    Text(localizationManager.currentLanguage == .russian 
                         ? "Выберите язык интерфейса" 
                         : "Select interface language")
                } footer: {
                    Text(localizationManager.currentLanguage == .russian
                         ? "Изменения применятся сразу после выбора"
                         : "Changes will apply immediately after selection")
                        .font(.caption)
                }
                
                // Превью языков
                Section {
                    VStack(spacing: 16) {
                        LanguagePreviewCard(language: .russian)
                        LanguagePreviewCard(language: .english)
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text(localizationManager.currentLanguage == .russian 
                         ? "Предпросмотр" 
                         : "Preview")
                }
            }
            .navigationTitle(localizationManager.currentLanguage == .russian 
                           ? "Язык" 
                           : "Language")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(localizationManager.currentLanguage == .russian 
                          ? "Готово" 
                          : "Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct LanguageOptionRow: View {
    let language: AppLanguage
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Флаг
                Text(language.icon)
                    .font(.system(size: 40))
                    .frame(width: 50, height: 50)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                // Информация
                VStack(alignment: .leading, spacing: 4) {
                    Text(language.nativeName)
                        .font(.body)
                        .fontWeight(isSelected ? .semibold : .regular)
                        .foregroundColor(.primary)
                    
                    Text(language.displayName)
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
}

struct LanguagePreviewCard: View {
    let language: AppLanguage
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Заголовок
            HStack {
                Text(language.icon)
                    .font(.title2)
                Text(language.nativeName)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Spacer()
            }
            
            // Превью текста
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(.blue)
                    Text(language == .russian ? "Информация" : "Information")
                        .font(.subheadline)
                }
                
                HStack {
                    Image(systemName: "cart.fill")
                        .foregroundColor(.green)
                    Text(language == .russian ? "Продукты" : "Products")
                        .font(.subheadline)
                }
                
                HStack {
                    Image(systemName: "gearshape.fill")
                        .foregroundColor(.gray)
                    Text(language == .russian ? "Настройки" : "Settings")
                        .font(.subheadline)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.05))
            .cornerRadius(8)
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    LanguagePickerView()
        .environmentObject(LocalizationManager())
}
