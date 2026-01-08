import SwiftUI

extension Color {
    // Цвета для карточек в разных темах
    static var cardBackground: Color {
        Color(uiColor: .secondarySystemBackground)
    }
    
    static var cardBorder: Color {
        Color(uiColor: .separator)
    }
    
    // Цвета для текста
    static var primaryText: Color {
        Color(uiColor: .label)
    }
    
    static var secondaryText: Color {
        Color(uiColor: .secondaryLabel)
    }
    
    // Цвета для гликемического индекса (одинаковые в обеих темах)
    static var giLow: Color {
        Color.green
    }
    
    static var giMedium: Color {
        Color.orange
    }
    
    static var giHigh: Color {
        Color.red
    }
    
    // Градиенты для карточек
    static var blueGradient: LinearGradient {
        LinearGradient(
            colors: [Color.blue, Color.blue.opacity(0.7)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var greenGradient: LinearGradient {
        LinearGradient(
            colors: [Color.green, Color.green.opacity(0.7)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var purpleGradient: LinearGradient {
        LinearGradient(
            colors: [Color.purple, Color.purple.opacity(0.7)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
