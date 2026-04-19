import SwiftUI

struct StatsView: View {
    @ObservedObject var player: Player
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text("LVL \(player.level)")
                    .font(.system(size: 24, weight: .bold, design: .monospaced))
                    .foregroundColor(.primary)
                Spacer()
                Text("💰 \(player.gold)")
                    .font(.system(.body, design: .monospaced))
                    .foregroundColor(.yellow)
            }
            
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 12)
                    
                    Capsule()
                        .fill(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * CGFloat(Double(player.xp) / Double(player.xpToNextLevel)), height: 12)
                        .animation(.spring(), value: player.xp)
                }
            }
            .frame(height: 12)
            
            Text("\(player.xp) / \(player.xpToNextLevel) XP")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 15).fill(Color(.systemBackground)).shadow(radius: 2))
        .padding(.horizontal)
    }
}
