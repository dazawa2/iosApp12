import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var localizationManager: LocalizationManager
    @State private var notificationsEnabled = true
    @State private var reminderEnabled = false
    @State private var userName = "Пользователь"
    @State private var diabetesType = "Тип 2"
    @State private var showThemePicker = false
    @State private var showLanguagePicker = false
    
    var body: some View {
        List {
                // Профиль
                Section(header: Text(localizationManager.localizedString(.profile)).font(.headline)) {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading) {
                            Text(userName)
                                .font(.headline)
                            Text("\(localizationManager.localizedString(.diabetes)) \(diabetesType)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Text(localizationManager.localizedString(.change))
                                .font(.caption)
                        }
                    }
                    .padding(.vertical, 4)
                    
                    NavigationLink(destination: PersonalDataView()) {
                        SettingsRow(
                            icon: "person.text.rectangle",
                            title: localizationManager.localizedString(.personalData),
                            subtitle: localizationManager.localizedString(.personalDataSubtitle),
                            color: .blue
                        )
                    }
                    
                    NavigationLink(destination: HealthDataView()) {
                        SettingsRow(
                            icon: "heart.text.square",
                            title: localizationManager.localizedString(.healthData),
                            subtitle: localizationManager.localizedString(.healthDataSubtitle),
                            color: .red
                        )
                    }
                }
                
                // Уведомления
                Section(header: Text(localizationManager.localizedString(.notifications)).font(.headline)) {
                    Toggle(isOn: $notificationsEnabled) {
                        SettingsRow(
                            icon: "bell.fill",
                            title: localizationManager.localizedString(.notifications),
                            subtitle: localizationManager.localizedString(.notificationsSubtitle),
                            color: .orange
                        )
                    }
                    .tint(.orange)
                    
                    Toggle(isOn: $reminderEnabled) {
                        SettingsRow(
                            icon: "clock.fill",
                            title: localizationManager.localizedString(.reminders),
                            subtitle: localizationManager.localizedString(.remindersSubtitle),
                            color: .purple
                        )
                    }
                    .tint(.purple)
                    .disabled(!notificationsEnabled)
                }
                
                // Внешний вид
                Section(header: Text(localizationManager.localizedString(.appearance)).font(.headline)) {
                    Button(action: {
                        showThemePicker = true
                    }) {
                        HStack {
                            SettingsRow(
                                icon: themeManager.currentTheme.icon,
                                title: localizationManager.localizedString(.themeSettings),
                                subtitle: themeManager.currentTheme.displayName(localizationManager: localizationManager),
                                color: .indigo
                            )
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .foregroundColor(.primary)
                    
                    Button(action: {
                        showLanguagePicker = true
                    }) {
                        HStack {
                            SettingsRow(
                                icon: "globe",
                                title: localizationManager.localizedString(.language),
                                subtitle: localizationManager.currentLanguage.nativeName,
                                color: .green
                            )
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .foregroundColor(.primary)
                }
                .sheet(isPresented: $showThemePicker) {
                    ThemePickerView()
                        .environmentObject(themeManager)
                        .environmentObject(localizationManager)
                        .presentationDetents([.medium, .large])
                }
                .sheet(isPresented: $showLanguagePicker) {
                    LanguagePickerView()
                        .environmentObject(localizationManager)
                        .presentationDetents([.medium, .large])
                }
                
                // Данные и хранение
                Section(header: Text(localizationManager.localizedString(.dataSection)).font(.headline)) {
                    NavigationLink(destination: ExportDataView()) {
                        SettingsRow(
                            icon: "square.and.arrow.up",
                            title: localizationManager.localizedString(.exportData),
                            subtitle: localizationManager.localizedString(.exportDataSubtitle),
                            color: .green
                        )
                    }
                    
                    Button(action: {}) {
                        HStack {
                            SettingsRow(
                                icon: "trash",
                                title: localizationManager.localizedString(.clearCache),
                                subtitle: localizationManager.localizedString(.clearCacheSubtitle),
                                color: .red
                            )
                            Spacer()
                        }
                    }
                }
                
                // О приложении
                Section(header: Text(localizationManager.localizedString(.aboutSection)).font(.headline)) {
                    NavigationLink(destination: AboutView()) {
                        SettingsRow(
                            icon: "info.circle",
                            title: localizationManager.localizedString(.aboutApp),
                            subtitle: localizationManager.localizedString(.aboutAppSubtitle),
                            color: .gray
                        )
                    }
                    
                    NavigationLink(destination: PrivacyView()) {
                        SettingsRow(
                            icon: "lock.shield",
                            title: localizationManager.localizedString(.privacy),
                            subtitle: localizationManager.localizedString(.privacySubtitle),
                            color: .cyan
                        )
                    }
                    
                    if let helpURL = URL(string: "https://example.com/help") {
                        Link(destination: helpURL) {
                            SettingsRow(
                                icon: "questionmark.circle",
                                title: localizationManager.localizedString(.help),
                                subtitle: localizationManager.localizedString(.helpSubtitle),
                                color: .teal
                            )
                        }
                    }
                }
        }
        .navigationTitle(localizationManager.localizedString(.settingsTitle))
        .navigationBarTitleDisplayMode(.large)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.white)
                .frame(width: 32, height: 32)
                .background(color)
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

// Заглушки для детальных экранов
struct PersonalDataView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        Form {
            Section(localizationManager.localizedString(.basicInfo)) {
                TextField(localizationManager.localizedString(.name), text: .constant("Иван"))
                TextField(localizationManager.localizedString(.age), text: .constant("45"))
                TextField(localizationManager.localizedString(.weight), text: .constant("85"))
                TextField(localizationManager.localizedString(.height), text: .constant("175"))
            }
            
            Section(localizationManager.localizedString(.diabetesType)) {
                Picker(localizationManager.localizedString(.type), selection: .constant(0)) {
                    Text(localizationManager.localizedString(.type1)).tag(0)
                    Text(localizationManager.localizedString(.type2)).tag(1)
                    Text(localizationManager.localizedString(.gestational)).tag(2)
                }
            }
        }
        .navigationTitle(localizationManager.localizedString(.personalData))
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HealthDataView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        Form {
            Section(localizationManager.localizedString(.targetGlucose)) {
                HStack {
                    Text(localizationManager.localizedString(.fasting))
                    Spacer()
                    Text("4.0 - 5.5 \(localizationManager.currentLanguage == .russian ? "ммоль/л" : "mmol/L")")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text(localizationManager.localizedString(.afterMeal))
                    Spacer()
                    Text("\(localizationManager.currentLanguage == .russian ? "до " : "up to ")7.8 \(localizationManager.currentLanguage == .russian ? "ммоль/л" : "mmol/L")")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("HbA1c")
                    Spacer()
                    Text("< 7%")
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle(localizationManager.localizedString(.healthData))
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ExportDataView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "square.and.arrow.up")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text(localizationManager.localizedString(.exportTitle))
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(localizationManager.localizedString(.exportDescription))
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button(action: {}) {
                Text(localizationManager.localizedString(.exportButton))
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
        }
        .padding()
        .navigationTitle(localizationManager.localizedString(.exportData))
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AboutView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text(localizationManager.localizedString(.aboutTitle))
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(localizationManager.localizedString(.version))
                    .foregroundColor(.secondary)
                
                Divider()
                    .padding(.vertical)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text(localizationManager.localizedString(.aboutApp))
                        .font(.headline)
                    
                    Text(localizationManager.localizedString(.aboutDescription))
                        .foregroundColor(.secondary)
                    
                    Text(localizationManager.localizedString(.developer))
                        .font(.headline)
                        .padding(.top)
                    
                    Text(localizationManager.localizedString(.developerInfo))
                        .foregroundColor(.secondary)
                }
                .padding()
            }
        }
        .navigationTitle(localizationManager.localizedString(.aboutApp))
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PrivacyView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(localizationManager.localizedString(.privacyTitle))
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(localizationManager.localizedString(.privacyDescription))
                
                Text(localizationManager.localizedString(.dataSecurity))
                    .font(.headline)
                    .padding(.top)
                
                Text(localizationManager.localizedString(.dataSecurityText))
                
                Text(localizationManager.localizedString(.contacts))
                    .font(.headline)
                    .padding(.top)
                
                Text(localizationManager.localizedString(.contactsText))
            }
            .padding()
        }
        .navigationTitle(localizationManager.localizedString(.privacy))
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
            .environmentObject(ThemeManager())
            .environmentObject(LocalizationManager())
    }
}
