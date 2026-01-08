import SwiftUI

enum ProductCategoryType: CaseIterable {
    case dairy, bakery, grains, vegetables, fruits, nuts, beverages, confectionery, alcohol, lowGI, calories
    
    var icon: String {
        switch self {
        case .dairy: return "cup.and.saucer.fill"
        case .bakery: return "birthday.cake.fill"
        case .grains: return "leaf.fill"
        case .vegetables: return "carrot.fill"
        case .fruits: return "apple.logo"
        case .nuts: return "circle.fill"
        case .beverages: return "waterbottle.fill"
        case .confectionery: return "gift.fill"
        case .alcohol: return "wineglass.fill"
        case .lowGI: return "heart.fill"
        case .calories: return "flame.fill"
        }
    }
    
    func name(localizationManager: LocalizationManager) -> String {
        switch self {
        case .dairy: return localizationManager.localizedString(.dairyProducts)
        case .bakery: return localizationManager.localizedString(.bakeryProducts)
        case .grains: return localizationManager.localizedString(.grainsCereals)
        case .vegetables: return localizationManager.localizedString(.vegetables)
        case .fruits: return localizationManager.localizedString(.fruits)
        case .nuts: return localizationManager.localizedString(.nuts)
        case .beverages: return localizationManager.localizedString(.beverages)
        case .confectionery: return localizationManager.localizedString(.confectionery)
        case .alcohol: return localizationManager.localizedString(.alcohol)
        case .lowGI: return localizationManager.localizedString(.lowGIProducts)
        case .calories: return localizationManager.localizedString(.calories)
        }
    }
    
    func description(localizationManager: LocalizationManager) -> String {
        switch self {
        case .dairy: return localizationManager.localizedString(.dairyProductsDesc)
        case .bakery: return localizationManager.localizedString(.bakeryProductsDesc)
        case .grains: return localizationManager.localizedString(.grainsCerealsDesc)
        case .vegetables: return localizationManager.localizedString(.vegetablesDesc)
        case .fruits: return localizationManager.localizedString(.fruitsDesc)
        case .nuts: return localizationManager.localizedString(.nutsDesc)
        case .beverages: return localizationManager.localizedString(.beveragesDesc)
        case .confectionery: return localizationManager.localizedString(.confectioneryDesc)
        case .alcohol: return localizationManager.localizedString(.alcoholDesc)
        case .lowGI: return localizationManager.localizedString(.lowGIProductsDesc)
        case .calories: return localizationManager.localizedString(.caloriesDesc)
        }
    }
}

struct ProductsView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @State private var searchText = ""
    
    var categories: [ProductCategoryType] {
        ProductCategoryType.allCases
    }
    
    var filteredCategories: [ProductCategoryType] {
        if searchText.isEmpty {
            return categories
        } else {
            return categories.filter { category in
                category.name(localizationManager: localizationManager).localizedCaseInsensitiveContains(searchText) ||
                category.description(localizationManager: localizationManager).localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        List {
            ForEach(filteredCategories, id: \.self) { category in
                NavigationLink(destination: destinationView(for: category)) {
                    CategoryRow(category: category, localizationManager: localizationManager)
                }
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            }
        }
        .listStyle(.plain)
        .searchable(text: $searchText, prompt: localizationManager.localizedString(.searchCategories))
        .navigationTitle(localizationManager.localizedString(.productsTitle))
        .navigationBarTitleDisplayMode(.large)
    }
    
    @ViewBuilder
    private func destinationView(for category: ProductCategoryType) -> some View {
        switch category {
        case .dairy:
            DairyProductsView()
        case .bakery:
            BakeryProductsView()
        case .grains:
            GrainsView()
        case .vegetables:
            VegetablesView()
        case .fruits:
            FruitsView()
        case .nuts:
            NutsView()
        case .beverages:
            BeveragesView()
        case .confectionery:
            ConfectioneryView()
        case .alcohol:
            AlcoholicBeveragesView()
        case .lowGI:
            LowGIProductsView()
        case .calories:
            CaloriesView()
        }
    }
}

struct CategoryRow: View {
    let category: ProductCategoryType
    let localizationManager: LocalizationManager
    
    var body: some View {
        HStack(spacing: 16) {
            // Иконка категории
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 56, height: 56)
                
                Image(systemName: category.icon)
                    .font(.system(size: 28))
                    .foregroundColor(.blue)
            }
            
            // Информация о категории
            VStack(alignment: .leading, spacing: 4) {
                Text(category.name(localizationManager: localizationManager))
                    .font(.headline)
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        ProductsView()
            .environmentObject(LocalizationManager())
    }
}
