import SwiftUI

struct AlcoholicBeveragesView: View {
    let products = [
        ("Пиво", 110, "Очень высокий ГИ", "🍺"),
        ("Вино красное сухое", 0, "Практически не влияет на ГИ", "🍷"),
        ("Вино белое сухое", 0, "Практически не влияет на ГИ", "🍷"),
        ("Шампанское", 50, "Средний ГИ", "🥂"),
        ("Водка", 0, "Не содержит углеводов", "🥃"),
        ("Коньяк", 0, "Не содержит углеводов", "🥃"),
        ("Ликер", 60, "Высокий ГИ из-за сахара", "🍸"),
        ("Коктейли сладкие", 70, "Высокий ГИ", "🍹")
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
        .navigationTitle("Спиртные напитки")
        .navigationBarTitleDisplayMode(.large)
    }
}
