import SwiftUI

struct QuestRowView: View {
    let quest: Quest
    let onToggle: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onToggle) {
                Image(systemName: quest.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(quest.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            
            VStack(alignment: .leading) {
                Text(quest.title)
                    .font(.headline)
                    .strikethrough(quest.isCompleted)
                    .foregroundColor(quest.isCompleted ? .secondary : .primary)
                
                Text("\(quest.difficulty.rawValue) • \(quest.difficulty.xpReward) XP")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            
            if !quest.isCompleted {
                Text("+💰\(quest.difficulty.goldReward)")
                    .font(.caption)
                    .padding(5)
                    .background(Color.yellow.opacity(0.2))
                    .cornerRadius(5)
            }
        }
        .padding(.vertical, 8)
    }
}
