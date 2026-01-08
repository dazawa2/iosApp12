import SwiftUI

struct InformationView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Вступление
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                        Text(localizationManager.localizedString(.aboutProgram))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text(localizationManager.localizedString(.aboutProgramText1))
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Text(localizationManager.localizedString(.aboutProgramText2))
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.blue.opacity(0.1))
                )
                
                // Хлебные единицы
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "equal.circle.fill")
                            .font(.title2)
                            .foregroundColor(.orange)
                        Text(localizationManager.localizedString(.breadUnits))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    HStack {
                        Text("1 \(localizationManager.currentLanguage == .russian ? "ХЕ" : "BU")")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                        Text("=")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text(localizationManager.localizedString(.breadUnitsFormula))
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    .padding(.vertical, 8)
                    
                    Divider()
                    
                    Text(localizationManager.localizedString(.breadUnitsDescription))
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(.yellow)
                        Text(localizationManager.localizedString(.breadUnitsExample))
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(12)
                    .background(Color.yellow.opacity(0.1))
                    .cornerRadius(8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.cardBackground)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
                )
                
                // Индивидуальные потребности
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "person.fill")
                            .font(.title2)
                            .foregroundColor(.purple)
                        Text(localizationManager.localizedString(.individualApproachTitle))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text(localizationManager.localizedString(.individualApproachText1))
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Text(localizationManager.localizedString(.individualApproachText2))
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.cardBackground)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
                )
                
                // Продукты с углеводами
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title2)
                            .foregroundColor(.red)
                        Text(localizationManager.localizedString(.carbProductsTitle))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text(localizationManager.localizedString(.carbProductsText))
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        BulletText(localizationManager.localizedString(.carbProduct1))
                        BulletText(localizationManager.localizedString(.carbProduct2))
                        BulletText(localizationManager.localizedString(.carbProduct3))
                        BulletText(localizationManager.localizedString(.carbProduct4))
                        BulletText(localizationManager.localizedString(.carbProduct5))
                        BulletText(localizationManager.localizedString(.carbProduct6))
                        BulletText(localizationManager.localizedString(.carbProduct7))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.red.opacity(0.1))
                )
                
                // Важное правило
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.title2)
                            .foregroundColor(.orange)
                        Text(localizationManager.localizedString(.importantToKnowTitle))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text(localizationManager.localizedString(.importantToKnowText1))
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text(localizationManager.localizedString(.importantToKnowText2))
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.orange.opacity(0.1))
                )
                
                // Сбалансированное питание
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.title2)
                            .foregroundColor(.green)
                        Text(localizationManager.localizedString(.balancedNutritionTitle))
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text(localizationManager.localizedString(.balancedNutritionText1))
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Text(localizationManager.localizedString(.balancedNutritionText2))
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.green.opacity(0.1))
                )
                
                // Источники
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizationManager.localizedString(.sources))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                    
                    Text(localizationManager.localizedString(.sourcesText))
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .italic()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.1))
                )
            }
            .padding()
        }
        .navigationTitle(localizationManager.localizedString(.information))
        .navigationBarTitleDisplayMode(.large)
    }
}

struct BulletText: View {
    let text: String
    
    init(_ text: String) {
        self.text = text
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .font(.body)
                .foregroundColor(.secondary)
            Text(text)
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        InformationView()
            .environmentObject(LocalizationManager())
    }
}
