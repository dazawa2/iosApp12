import SwiftUI

struct GrainsView: View {
    let products = [
        ("Гречка", 50, "Отличный источник белка", "🌾"),
        ("Овсянка", 55, "Богата клетчаткой", "🥣"),
        ("Рис белый", 70, "Высокий ГИ", "🍚"),
        ("Рис коричневый", 50, "Средний ГИ", "🍚"),
        ("Киноа", 53, "Полноценный белок", "🌾"),
        ("Перловка", 22, "Низкий ГИ", "🌾"),
        ("Булгур", 48, "Хороший источник клетчатки", "🌾"),
        ("Кукурузная крупа", 70, "Высокий ГИ", "🌽")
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
        .navigationTitle("Крупы, злаки")
        .navigationBarTitleDisplayMode(.large)
    }
}
