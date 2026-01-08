import SwiftUI

struct NutrientCalorie: Identifiable {
    let id = UUID()
    let name: String
    let caloriesPerGram: Int
    let emoji: String
    let color: Color
}

struct CalorieProduct: Identifiable {
    let id = UUID()
    let name: String
    let calories: Int
    let emoji: String
    let category: String
}

struct CaloriesView: View {
    let nutrients = [
        NutrientCalorie(name: "Вода", caloriesPerGram: 0, emoji: "💧", color: .blue),
        NutrientCalorie(name: "Белки", caloriesPerGram: 4, emoji: "🥩", color: .green),
        NutrientCalorie(name: "Углеводы", caloriesPerGram: 4, emoji: "🍞", color: .orange),
        NutrientCalorie(name: "Алкоголь", caloriesPerGram: 7, emoji: "🍷", color: .purple),
        NutrientCalorie(name: "Жиры", caloriesPerGram: 9, emoji: "🧈", color: .red)
    ]
    
    let lowCalorieProducts = [
        CalorieProduct(name: "Огурцы", calories: 15, emoji: "🥒", category: "Низкокалорийные"),
        CalorieProduct(name: "Помидоры", calories: 20, emoji: "🍅", category: "Низкокалорийные"),
        CalorieProduct(name: "Салат листовой", calories: 12, emoji: "🥬", category: "Низкокалорийные"),
        CalorieProduct(name: "Брокколи", calories: 34, emoji: "🥦", category: "Низкокалорийные"),
        CalorieProduct(name: "Шпинат", calories: 23, emoji: "🥬", category: "Низкокалорийные"),
        CalorieProduct(name: "Сельдерей", calories: 16, emoji: "🌿", category: "Низкокалорийные"),
        CalorieProduct(name: "Грибы", calories: 22, emoji: "🍄", category: "Низкокалорийные")
    ]
    
    let proteinProducts = [
        CalorieProduct(name: "Куриная грудка", calories: 110, emoji: "🍗", category: "Белковые"),
        CalorieProduct(name: "Треска", calories: 82, emoji: "🐟", category: "Белковые"),
        CalorieProduct(name: "Креветки", calories: 99, emoji: "🦐", category: "Белковые"),
        CalorieProduct(name: "Творог обезжиренный", calories: 71, emoji: "🧀", category: "Белковые"),
        CalorieProduct(name: "Яичный белок", calories: 52, emoji: "🥚", category: "Белковые"),
        CalorieProduct(name: "Тофу", calories: 76, emoji: "🧊", category: "Белковые")
    ]
    
    let highCalorieProducts = [
        CalorieProduct(name: "Масло растительное", calories: 900, emoji: "🫒", category: "Высококалорийные"),
        CalorieProduct(name: "Сливочное масло", calories: 748, emoji: "🧈", category: "Высококалорийные"),
        CalorieProduct(name: "Орехи грецкие", calories: 654, emoji: "🥜", category: "Высококалорийные"),
        CalorieProduct(name: "Миндаль", calories: 609, emoji: "🥜", category: "Высококалорийные"),
        CalorieProduct(name: "Шоколад темный", calories: 546, emoji: "🍫", category: "Высококалорийные"),
        CalorieProduct(name: "Авокадо", calories: 160, emoji: "🥑", category: "Высококалорийные"),
        CalorieProduct(name: "Сыр жирный", calories: 350, emoji: "🧀", category: "Высококалорийные")
    ]
    
    let fruitProducts = [
        CalorieProduct(name: "Яблоко", calories: 52, emoji: "🍎", category: "Фрукты"),
        CalorieProduct(name: "Банан", calories: 96, emoji: "🍌", category: "Фрукты"),
        CalorieProduct(name: "Апельсин", calories: 47, emoji: "🍊", category: "Фрукты"),
        CalorieProduct(name: "Клубника", calories: 32, emoji: "🍓", category: "Фрукты"),
        CalorieProduct(name: "Арбуз", calories: 30, emoji: "🍉", category: "Фрукты")
    ]
    
    var body: some View {
        List {
            // Информация о похудении
            Section {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("Рекомендации по снижению веса")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                            Text("Если Вы хотите похудеть, обсудите это со специалистом по диабету")
                                .font(.subheadline)
                        }
                        
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                            Text("Рекомендуемая скорость снижения веса: **500 г в неделю**")
                                .font(.subheadline)
                        }
                        
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                            Text("Для похудения достаточно диеты на **1500 ккал в день**")
                                .font(.subheadline)
                        }
                    }
                }
                .padding(.vertical, 4)
            }
            
            // Предупреждение об инсулине
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.orange)
                        Text("Важно!")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                    }
                    
                    Text("При уменьшении потребления углеводов необходимо уменьшить дозу инсулина короткого действия, чтобы избежать развития гипогликемии")
                        .font(.subheadline)
                        .foregroundColor(.orange)
                }
                .padding(.vertical, 4)
            }
            
            // Таблица энергетической ценности
            Section(header: Text("Энергетическая ценность нутриентов").font(.headline)) {
                VStack(spacing: 0) {
                    ForEach(nutrients) { nutrient in
                        HStack {
                            Text(nutrient.emoji)
                                .font(.title2)
                                .frame(width: 40)
                            
                            Text(nutrient.name)
                                .font(.body)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Spacer()
                            
                            Text("\(nutrient.caloriesPerGram) ккал")
                                .font(.body)
                                .fontWeight(.bold)
                                .foregroundColor(nutrient.color)
                            
                            Text("/ 1г")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 8)
                        
                        if nutrient.id != nutrients.last?.id {
                            Divider()
                        }
                    }
                }
            }
            
            // Конверсия
            Section {
                HStack {
                    Image(systemName: "arrow.left.arrow.right")
                        .foregroundColor(.blue)
                    Text("1 ккал = 4,2 кДж (килоджоуля)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            // Рекомендации
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Как снизить калорийность рациона")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .top, spacing: 8) {
                            Text("✓")
                                .foregroundColor(.green)
                            Text("Ограничьте потребление **жиров** (9 ккал/г)")
                                .font(.subheadline)
                        }
                        
                        HStack(alignment: .top, spacing: 8) {
                            Text("✓")
                                .foregroundColor(.green)
                            Text("Ограничьте потребление **алкоголя** (7 ккал/г)")
                                .font(.subheadline)
                        }
                        
                        HStack(alignment: .top, spacing: 8) {
                            Text("✓")
                                .foregroundColor(.green)
                            Text("Отдавайте предпочтение **белковым** и **овощным** продуктам")
                                .font(.subheadline)
                        }
                    }
                }
                .padding(.vertical, 4)
            }
            
            // Примеры продуктов
            Section(header: Text("Низкокалорийные продукты (до 50 ккал/100г)").font(.headline)) {
                ForEach(lowCalorieProducts) { product in
                    CalorieProductRow(product: product)
                }
            }
            
            Section(header: Text("Белковые продукты (50-150 ккал/100г)").font(.headline)) {
                ForEach(proteinProducts) { product in
                    CalorieProductRow(product: product)
                }
            }
            
            Section(header: Text("Фрукты (30-100 ккал/100г)").font(.headline)) {
                ForEach(fruitProducts) { product in
                    CalorieProductRow(product: product)
                }
            }
            
            Section(header: Text("Высококалорийные продукты (>150 ккал/100г)").font(.headline)) {
                ForEach(highCalorieProducts) { product in
                    CalorieProductRow(product: product)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Калории")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct CalorieProductRow: View {
    let product: CalorieProduct
    
    var calorieColor: Color {
        switch product.calories {
        case 0..<50: return .green
        case 50..<150: return .blue
        case 150..<300: return .orange
        default: return .red
        }
    }
    
    var body: some View {
        HStack(spacing: 12) {
            Text(product.emoji)
                .font(.system(size: 32))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.body)
                    .fontWeight(.medium)
                
                Text(product.category)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(product.calories)")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(calorieColor)
                
                Text("ккал/100г")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        CaloriesView()
    }
}
