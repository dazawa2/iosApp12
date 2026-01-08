import SwiftUI

struct ProductItem: Identifiable {
    let id = UUID()
    let name: String
    let emoji: String
}

struct LowGIProductsView: View {
    let products = [
        // Продукты, состоящие преимущественно из воды (Овощи)
        ProductItem(name: "Баклажаны", emoji: "🍆"),
        ProductItem(name: "Цветная капуста", emoji: "🥦"),
        ProductItem(name: "Зеленые бобы", emoji: "🫛"),
        ProductItem(name: "Брокколи", emoji: "🥦"),
        ProductItem(name: "Грибы", emoji: "🍄"),
        ProductItem(name: "Цикорий", emoji: "🥬"),
        ProductItem(name: "Китайский салат", emoji: "🥬"),
        ProductItem(name: "Огурцы", emoji: "🥒"),
        ProductItem(name: "Салат-латук", emoji: "🥬"),
        ProductItem(name: "Зеленый горошек свежий", emoji: "🫛"),
        ProductItem(name: "Фенхель", emoji: "🌿"),
        ProductItem(name: "Белокочанная капуста", emoji: "🥬"),
        ProductItem(name: "Брюссельская капуста", emoji: "🥬"),
        ProductItem(name: "Квашеная капуста", emoji: "🥬"),
        ProductItem(name: "Кольраби", emoji: "🥬"),
        ProductItem(name: "Морковь", emoji: "🥕"),
        ProductItem(name: "Лук-порей", emoji: "🧅"),
        ProductItem(name: "Свекла", emoji: "🧅"),
        ProductItem(name: "Перец", emoji: "🫑"),
        ProductItem(name: "Редис", emoji: "🥕"),
        ProductItem(name: "Редька", emoji: "🥕"),
        ProductItem(name: "Ревень", emoji: "🌿"),
        ProductItem(name: "Сельдерей", emoji: "🌿"),
        ProductItem(name: "Спаржа", emoji: "🥒"),
        ProductItem(name: "Шпинат", emoji: "🥬"),
        ProductItem(name: "Помидоры", emoji: "🍅"),
        ProductItem(name: "Кабачки", emoji: "🥒"),
        ProductItem(name: "Лук", emoji: "🧅"),
        
        // Продукты с высоким содержанием белка
        ProductItem(name: "Филе курицы", emoji: "🍗"),
        ProductItem(name: "Филе индейки", emoji: "🍗"),
        ProductItem(name: "Нежирная говядина", emoji: "🥩"),
        ProductItem(name: "Сосиски <20% жира", emoji: "🌭"),
        ProductItem(name: "Форель", emoji: "🐟"),
        ProductItem(name: "Пикша", emoji: "🐟"),
        ProductItem(name: "Треска", emoji: "🐟"),
        ProductItem(name: "Креветки", emoji: "🦐"),
        ProductItem(name: "Крабы", emoji: "🦀"),
        ProductItem(name: "Сыр нежирный ≤20%", emoji: "🧀"),
        ProductItem(name: "Творог", emoji: "🧀"),
        ProductItem(name: "Соевые продукты", emoji: "🫘"),
        ProductItem(name: "Тофу", emoji: "🧊"),
        ProductItem(name: "Яичный белок", emoji: "🥚"),
        ProductItem(name: "Яйца целые", emoji: "🥚"),
        
        // Продукты с высоким содержанием жира
        ProductItem(name: "Сливочное масло", emoji: "🧈"),
        ProductItem(name: "Маргарин", emoji: "🧈"),
        ProductItem(name: "Растительное масло", emoji: "🫒"),
        ProductItem(name: "Оливковое масло", emoji: "🫒"),
        ProductItem(name: "Жирное мясо >20%", emoji: "🥩"),
        ProductItem(name: "Жирные сосиски >20%", emoji: "🌭"),
        ProductItem(name: "Угорь", emoji: "🐟"),
        ProductItem(name: "Скумбрия", emoji: "🐟"),
        ProductItem(name: "Лосось", emoji: "🐟"),
        ProductItem(name: "Сыр жирный >20%", emoji: "🧀"),
        ProductItem(name: "Авокадо", emoji: "🥑"),
        ProductItem(name: "Орехи", emoji: "🥜"),
        ProductItem(name: "Семена чиа", emoji: "🌾")
    ]
    
    var body: some View {
        List {
            // Информационный блок
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("ℹ️ Стандартная порция данных продуктов не приводит к повышению уровня сахара в крови")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.vertical, 4)
                    
                    Text("⚠️ При избыточном весе следует уменьшить содержание жирных продуктов в рационе")
                        .font(.subheadline)
                        .foregroundColor(.orange)
                        .padding(.vertical, 4)
                }
            }
            
            // Список продуктов
            Section(header: Text("Все продукты (\(products.count))")) {
                ForEach(products) { product in
                    HStack(spacing: 12) {
                        Text(product.emoji)
                            .font(.system(size: 32))
                        
                        Text(product.name)
                            .font(.body)
                        
                        Spacer()
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Не повышают сахар")
        .navigationBarTitleDisplayMode(.large)
    }
}
