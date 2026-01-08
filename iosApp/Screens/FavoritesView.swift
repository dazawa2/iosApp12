import SwiftUI

struct FavoriteItem: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let info: String
    let emoji: String
}

struct FavoritesView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @State private var favorites: [FavoriteItem] = [
        FavoriteItem(name: "Гречневая каша", type: "Завтрак", info: "ГИ: 50, порция 150г", emoji: "🌾"),
        FavoriteItem(name: "Куриная грудка с овощами", type: "Обед", info: "Белок + клетчатка", emoji: "🍗"),
        FavoriteItem(name: "Яблоко", type: "Перекус", info: "ГИ: 38, 1 среднее", emoji: "🍎"),
        FavoriteItem(name: "Овощной салат", type: "Ужин", info: "Низкий ГИ", emoji: "🥗"),
        FavoriteItem(name: "Орехи", type: "Перекус", info: "30г, полезные жиры", emoji: "🥜"),
        FavoriteItem(name: "Йогурт натуральный", type: "Завтрак", info: "ГИ: 35, без сахара", emoji: "🥛")
    ]
    
    var body: some View {
        Group {
                if favorites.isEmpty {
                    EmptyFavoritesView()
                } else {
                    List {
                        ForEach(favorites) { item in
                            FavoriteRow(item: item, localizationManager: localizationManager)
                                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                        }
                        .onDelete(perform: deleteFavorites)
                    }
                    .listStyle(.plain)
                }
        }
        .navigationTitle(localizationManager.localizedString(.favoritesTitle))
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            if !favorites.isEmpty {
                EditButton()
            }
        }
        .animation(.default, value: favorites.count)
    }
    
    private func deleteFavorites(at offsets: IndexSet) {
        favorites.remove(atOffsets: offsets)
    }
}

struct FavoriteRow: View {
    let item: FavoriteItem
    let localizationManager: LocalizationManager
    
    var body: some View {
        HStack(spacing: 16) {
            Text(item.emoji)
                .font(.system(size: 50))
            
            VStack(alignment: .leading, spacing: 6) {
                Text(item.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                HStack {
                    Image(systemName: mealIcon(for: item.type))
                        .font(.caption)
                        .foregroundColor(.blue)
                    
                    Text(localizedMealType(item.type))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Text(item.info)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
    
    private func localizedMealType(_ type: String) -> String {
        switch type {
        case "Завтрак": return localizationManager.localizedString(.breakfast)
        case "Обед": return localizationManager.localizedString(.lunch)
        case "Ужин": return localizationManager.localizedString(.dinner)
        case "Перекус": return localizationManager.localizedString(.snack)
        default: return type
        }
    }
    
    private func mealIcon(for type: String) -> String {
        switch type {
        case "Завтрак": return "sunrise.fill"
        case "Обед": return "sun.max.fill"
        case "Ужин": return "moon.fill"
        case "Перекус": return "leaf.fill"
        default: return "fork.knife"
        }
    }
}

struct EmptyFavoritesView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "heart.slash.fill")
                .font(.system(size: 70))
                .foregroundColor(.gray)
            
            Text(localizationManager.localizedString(.favoritesEmpty))
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(localizationManager.localizedString(.favoritesEmptyDesc))
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    NavigationStack {
        FavoritesView()
            .environmentObject(LocalizationManager())
    }
}
