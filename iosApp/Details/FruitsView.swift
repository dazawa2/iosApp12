import SwiftUI

struct FruitsView: View {
    let products = [
        ("Яблоко", 38, "Богато клетчаткой и витаминами", "🍎"),
        ("Банан", 60, "Источник калия", "🍌"),
        ("Апельсин", 40, "Богат витамином C", "🍊"),
        ("Груша", 38, "Хороший источник клетчатки", "🍐"),
        ("Виноград", 45, "Средний ГИ", "🍇"),
        ("Арбуз", 72, "Высокий ГИ, но мало углеводов", "🍉"),
        ("Клубника", 25, "Низкий ГИ", "🍓"),
        ("Черника", 25, "Антиоксиданты", "🫐"),
        ("Малина", 25, "Низкий ГИ, богата клетчаткой", "🍇"),
        ("Персик", 35, "Низкий ГИ", "🍑"),
        ("Слива", 35, "Низкий ГИ", "🍑"),
        ("Ананас", 66, "Высокий ГИ", "🍍")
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
        .navigationTitle("Фрукты, ягоды")
        .navigationBarTitleDisplayMode(.large)
    }
}
