import SwiftUI

struct NutsView: View {
    let products = [
        ("Миндаль", 15, "Полезные жиры и белок", "🥜"),
        ("Грецкие орехи", 15, "Омега-3 жирные кислоты", "🥜"),
        ("Кешью", 25, "Низкий ГИ", "🥜"),
        ("Фундук", 15, "Богат витамином E", "🌰"),
        ("Арахис", 15, "Источник белка", "🥜"),
        ("Изюм", 65, "Высокий ГИ", "🍇"),
        ("Курага", 30, "Средний ГИ", "🍑"),
        ("Чернослив", 29, "Низкий ГИ", "🍑"),
        ("Семена чиа", 1, "Суперфуд", "🌾"),
        ("Семена льна", 1, "Омега-3", "🌾"),
        ("Тыквенные семечки", 25, "Богаты магнием", "🎃"),
        ("Кунжут", 35, "Источник кальция", "🌾")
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
        .navigationTitle("Орехи, сухофрукты, семена")
        .navigationBarTitleDisplayMode(.large)
    }
}
