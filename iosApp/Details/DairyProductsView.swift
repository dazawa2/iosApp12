import SwiftUI

struct DairyProduct: Identifiable {
    let id = UUID()
    let nameRu: String
    let nameEn: String
    let glycemicIndex: Int
    let descriptionRu: String
    let descriptionEn: String
    let emoji: String
    let breadUnits: Double
    let servingSizeRu: String
    let servingSizeEn: String
    let category: DairyCategory
    
    func name(language: AppLanguage) -> String {
        language == .russian ? nameRu : nameEn
    }
    
    func description(language: AppLanguage) -> String {
        language == .russian ? descriptionRu : descriptionEn
    }
    
    func servingSize(language: AppLanguage) -> String {
        language == .russian ? servingSizeRu : servingSizeEn
    }
    
    var giColor: Color {
        switch glycemicIndex {
        case ..<55: return .green
        case 55..<70: return .orange
        default: return .red
        }
    }
    
    func giLabel(localizationManager: LocalizationManager) -> String {
        switch glycemicIndex {
        case ..<55: return localizationManager.localizedString(.giLow)
        case 55..<70: return localizationManager.localizedString(.giMedium)
        default: return localizationManager.localizedString(.giHigh)
        }
    }
}

enum DairyCategory: String, CaseIterable {
    case milk
    case dairyProducts
    case iceCream
    
    var icon: String {
        switch self {
        case .milk: return "🥛"
        case .dairyProducts: return "🧀"
        case .iceCream: return "🍦"
        }
    }
    
    func name(localizationManager: LocalizationManager) -> String {
        switch self {
        case .milk: return localizationManager.localizedString(.milk)
        case .dairyProducts: return localizationManager.localizedString(.dairyProductsCategory)
        case .iceCream: return localizationManager.localizedString(.iceCream)
        }
    }
}

struct DairyProductsView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @State private var searchText = ""
    @State private var selectedCategory: DairyCategory? = .milk
    
    var allProducts: [DairyProduct] {
        createAllDairyProducts()
    }
    
    var filteredProducts: [DairyProduct] {
        var products = allProducts
        
        // Фильтр по категории
        if let category = selectedCategory {
            products = products.filter { $0.category == category }
        }
        
        // Фильтр по поисковому запросу
        if !searchText.isEmpty {
            products = products.filter {
                $0.name(language: localizationManager.currentLanguage).localizedCaseInsensitiveContains(searchText) ||
                $0.description(language: localizationManager.currentLanguage).localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return products
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Поисковая форма
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField(localizationManager.localizedString(.searchProducts), text: $searchText)
                            .textFieldStyle(.plain)
                        
                        if !searchText.isEmpty {
                            Button(action: { searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.1))
                    )
                    
                    // Фильтр по категориям
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(DairyCategory.allCases, id: \.self) { category in
                                CategoryFilterButton(
                                    title: category.name(localizationManager: localizationManager),
                                    icon: category.icon,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                // Результаты поиска или категории
                if !searchText.isEmpty {
                    // Результаты поиска
                    VStack(alignment: .leading, spacing: 12) {
                        Text("\(localizationManager.localizedString(.found)) \(filteredProducts.count)")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(filteredProducts) { product in
                                ProductCard(product: product, localizationManager: localizationManager)
                            }
                        }
                        .padding(.horizontal)
                    }
                } else {
                                            // Показать продукты выбранной категории
                        LazyVStack(spacing: 12) {
                            ForEach(filteredProducts) { product in
                                ProductCard(product: product, localizationManager: localizationManager)
                            }
                        }
                        .padding(.horizontal)
                }
            }
            .padding(.bottom)
        }
        .navigationTitle(localizationManager.localizedString(.dairyProductsTitle))
        .navigationBarTitleDisplayMode(.large)
    }
}

struct CategoryFilterButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Text(icon)
                Text(title)
                    .font(.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? Color.blue : Color.gray.opacity(0.1))
            )
            .foregroundColor(isSelected ? .white : .primary)
        }
    }
}

struct CategorySection: View {
    let category: DairyCategory
    let products: [DairyProduct]
    let localizationManager: LocalizationManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(category.icon)
                    .font(.title2)
                Text(category.name(localizationManager: localizationManager))
                    .font(.title3)
                    .fontWeight(.bold)
                Spacer()
                Text("\(products.count) \(localizationManager.localizedString(.types))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(products) { product in
                        HorizontalProductCard(product: product, localizationManager: localizationManager)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

struct HorizontalProductCard: View {
    let product: DairyProduct
    let localizationManager: LocalizationManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Emoji и ГИ
            HStack {
                Text(product.emoji)
                    .font(.system(size: 40))
                Spacer()
                Text("\(product.glycemicIndex)")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(6)
                    .background(
                        Circle()
                            .fill(product.giColor)
                    )
            }
            
            // Название
            Text(product.name(language: localizationManager.currentLanguage))
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
            
            // Хлебные единицы
            HStack(spacing: 4) {
                Image(systemName: "equal.circle.fill")
                    .font(.caption)
                    .foregroundColor(.orange)
                Text(String(format: "%.2f \(localizationManager.localizedString(.breadUnit))", product.breadUnits))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.orange.opacity(0.1))
            )
            
            // Размер порции
            Text(product.servingSize(language: localizationManager.currentLanguage))
                .font(.caption2)
                .foregroundColor(.secondary)
            
            Spacer()
        }
        .frame(width: 160, height: 200)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBackground)
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
        )
    }
}

struct ProductCard: View {
    let product: DairyProduct
    let localizationManager: LocalizationManager
    
    var body: some View {
        HStack(spacing: 16) {
            // Emoji
            Text(product.emoji)
                .font(.system(size: 50))
                .frame(width: 70, height: 70)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.gray.opacity(0.1))
                )
            
            VStack(alignment: .leading, spacing: 6) {
                // Название
                Text(product.name(language: localizationManager.currentLanguage))
                    .font(.headline)
                    .fontWeight(.semibold)
                
                // Описание
                Text(product.description(language: localizationManager.currentLanguage))
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 12) {
                    // Хлебные единицы
                    HStack(spacing: 4) {
                        Image(systemName: "equal.circle.fill")
                            .font(.caption)
                            .foregroundColor(.orange)
                        Text(String(format: "%.2f \(localizationManager.localizedString(.breadUnit))", product.breadUnits))
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                    }
                    
                    // Размер порции
                    Text("• \(product.servingSize(language: localizationManager.currentLanguage))")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                // ГИ
                HStack(spacing: 6) {
                    Text("\(localizationManager.localizedString(.gi)):")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text("\(product.glycemicIndex)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(
                            Capsule()
                                .fill(product.giColor)
                        )
                    Text(product.giLabel(localizationManager: localizationManager))
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBackground)
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
        )
    }
}

#Preview {
    NavigationStack {
        DairyProductsView()
            .environmentObject(LocalizationManager())
    }
}
