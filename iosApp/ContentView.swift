import SwiftUI

enum NavigationItem: Hashable, CaseIterable {
    case information
    case products
    case favorites
    case settings
    
    func title(localizationManager: LocalizationManager) -> String {
        switch self {
        case .information: return localizationManager.localizedString(.information)
        case .products: return localizationManager.localizedString(.products)
        case .favorites: return localizationManager.localizedString(.favorites)
        case .settings: return localizationManager.localizedString(.settings)
        }
    }
    
    var icon: String {
        switch self {
        case .information: return "info.circle.fill"
        case .products: return "cart.fill"
        case .favorites: return "heart.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @State private var selectedItem: NavigationItem? = .information
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if horizontalSizeClass == .regular {
            // iPad: NavigationSplitView
            NavigationSplitView {
                List(NavigationItem.allCases, id: \.self, selection: $selectedItem) { item in
                    NavigationLink(value: item) {
                        Label(item.title(localizationManager: localizationManager), systemImage: item.icon)
                    }
                }
                .navigationTitle(localizationManager.currentLanguage == .russian ? "Меню" : "Menu")
            } detail: {
                if let selectedItem = selectedItem {
                    destinationView(for: selectedItem)
                } else {
                    Text(localizationManager.localizedString(.selectSection))
                        .foregroundStyle(.secondary)
                }
            }
        } else {
            // iPhone: TabView
            TabView(selection: Binding(
                get: { selectedItem ?? .information },
                set: { selectedItem = $0 }
            )) {
                ForEach(NavigationItem.allCases, id: \.self) { item in
                    destinationView(for: item)
                        .tabItem {
                            Label(item.title(localizationManager: localizationManager), systemImage: item.icon)
                        }
                        .tag(item)
                }
            }
            .tint(.blue)
        }
    }
    
    @ViewBuilder
    private func destinationView(for item: NavigationItem) -> some View {
        switch item {
        case .information:
            NavigationStack {
                InformationView()
            }
        case .products:
            NavigationStack {
                ProductsView()
            }
        case .favorites:
            NavigationStack {
                FavoritesView()
            }
        case .settings:
            NavigationStack {
                SettingsView()
            }
        }
    }
}

#Preview("iPhone") {
    ContentView()
        .environment(\.horizontalSizeClass, .compact)
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}

#Preview("iPad") {
    ContentView()
        .environment(\.horizontalSizeClass, .regular)
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}
