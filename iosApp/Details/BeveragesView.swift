import SwiftUI

struct BeveragesView: View {
    let products = [
        ("Вода", 0, "Не влияет на уровень сахара", "💧"),
        ("Чай без сахара", 0, "Не влияет на ГИ", "🍵"),
        ("Кофе без сахара", 0, "Не влияет на ГИ", "☕"),
        ("Апельсиновый сок", 50, "Средний ГИ", "🍊"),
        ("Яблочный сок", 40, "Средний ГИ", "🍎"),
        ("Кола", 63, "Высокий ГИ", "🥤"),
        ("Лимонад", 60, "Высокий ГИ", "🥤"),
        ("Квас", 30, "Низкий ГИ", "🍺"),
        ("Компот без сахара", 30, "Зависит от фруктов", "🥤"),
        ("Газированная вода", 0, "Не влияет на ГИ", "💧")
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
        .navigationTitle("Безалкогольные напитки")
        .navigationBarTitleDisplayMode(.large)
    }
}
