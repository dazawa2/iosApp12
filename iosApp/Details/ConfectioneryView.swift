import SwiftUI

struct ConfectioneryView: View {
    let products = [
        ("Шоколад молочный", 70, "Высокий ГИ, ограничить", "🍫"),
        ("Шоколад горький 70%", 25, "Низкий ГИ", "🍫"),
        ("Конфеты", 80, "Очень высокий ГИ", "🍬"),
        ("Печенье", 70, "Высокий ГИ", "🍪"),
        ("Торт", 75, "Высокий ГИ и калорийность", "🎂"),
        ("Пирожное", 75, "Высокий ГИ", "🧁"),
        ("Зефир", 65, "Высокий ГИ", "🍭"),
        ("Мармелад", 30, "Зависит от состава", "🍬"),
        ("Вафли", 80, "Очень высокий ГИ", "🧇")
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
        .navigationTitle("Кондитерские изделия")
        .navigationBarTitleDisplayMode(.large)
    }
}
