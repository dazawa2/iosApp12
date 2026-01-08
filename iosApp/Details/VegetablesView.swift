import SwiftUI

struct VegetablesView: View {
    let products = [
        ("Брокколи", 15, "Низкокалорийный, богат витаминами", "🥦"),
        ("Морковь сырая", 35, "Богата бета-каротином", "🥕"),
        ("Морковь вареная", 85, "ГИ повышается при варке", "🥕"),
        ("Картофель вареный", 70, "Высокий ГИ", "🥔"),
        ("Картофель печеный", 95, "Очень высокий ГИ", "🥔"),
        ("Чечевица", 30, "Богата белком и клетчаткой", "🫘"),
        ("Фасоль", 35, "Отличный источник белка", "🫘"),
        ("Нут", 30, "Низкий ГИ", "🫘"),
        ("Помидоры", 10, "Очень низкий ГИ", "🍅"),
        ("Огурцы", 15, "Минимум углеводов", "🥒"),
        ("Капуста", 15, "Богата витамином C", "🥬"),
        ("Свекла", 65, "Средний-высокий ГИ", "🧅")
    ]
    
    var body: some View {
        List {
            ForEach(products, id: \.0) { product in
                ProductDetailRow(
                    name: product.0,
                    emoji: product.3,
                    description: product.2,
                    glycemicIndex: product.1,
                    giColor: product.1 < 55 ? .green : (product.1 < 70 ? .orange : .red),
                    giLabel: product.1 < 55 ? "Низкий" : (product.1 < 70 ? "Средний" : "Высокий")
                )
            }
        }
        .listStyle(.plain)
        .navigationTitle("Овощи, бобовые, корнеплоды")
        .navigationBarTitleDisplayMode(.large)
    }
}
