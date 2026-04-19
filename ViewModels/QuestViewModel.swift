import Foundation
import SwiftUI

class QuestViewModel: ObservableObject {
    @Published var quests: [Quest] = []
    @Published var player = Player()
    
    init() {
        loadData()
    }
    
    func addQuest(title: String, difficulty: QuestDifficulty) {
        let newQuest = Quest(title: title, difficulty: difficulty)
        quests.append(newQuest)
        saveData()
    }
    
    func toggleQuest(quest: Quest) {
        if let index = quests.firstIndex(where: { $0.id == quest.id }) {
            quests[index].isCompleted.toggle()
            
            if quests[index].isCompleted {
                player.addExperience(amount: quest.difficulty.xpReward)
                player.addGold(amount: quest.difficulty.goldReward)
            }
            saveData()
        }
    }
    
    func deleteQuest(at offsets: IndexSet) {
        quests.remove(atOffsets: offsets)
        saveData()
    }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(quests) {
            UserDefaults.standard.set(encoded, forKey: "SavedQuests")
        }
        // Player data would be saved similarly in a full app
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: "SavedQuests"),
           let decoded = try? JSONDecoder().decode([Quest].self, from: data) {
            quests = decoded
        }
    }
}
