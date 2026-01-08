import SwiftUI

struct ProductDetailRow: View {
    let name: String
    let emoji: String
    let description: String
    let glycemicIndex: Int
    let giColor: Color
    let giLabel: String
    
    var body: some View {
        HStack(spacing: 12) {
            Text(emoji)
                .font(.system(size: 40))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("ГИ")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                
                Text("\(glycemicIndex)")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(giColor)
                
                Text(giLabel)
                    .font(.caption2)
                    .foregroundColor(giColor)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ProductDetailRow(
        name: "Молоко цельное",
        emoji: "🥛",
        description: "Источник кальция и белка",
        glycemicIndex: 30,
        giColor: .green,
        giLabel: "Низкий"
    )
}
