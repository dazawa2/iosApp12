import SwiftUI

struct BakeryProductsView: View {
    let products = [
        ("Белый хлеб", 85, "Высокий ГИ, ограничить", "🍞"),
        ("Цельнозерновой хлеб", 45, "Богат клетчаткой", "🍞"),
        ("Ржаной хлеб", 50, "Средний ГИ", "🍞"),
        ("Багет", 95, "Очень высокий ГИ", "🥖"),
        ("Батон", 80, "Высокий ГИ", "🥖"),
        ("Булочка сдобная", 75, "Высокий ГИ", "🥐"),
        ("Круассан", 70, "Высокий ГИ и жирность", "🥐")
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
        .navigationTitle("Хлебобулочные изделия")
        .navigationBarTitleDisplayMode(.large)
    }
}
