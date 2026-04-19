import Foundation

class Player: ObservableObject, Codable {
    @Published var level: Int = 1
    @Published var xp: Int = 0
    @Published var gold: Int = 0
    
    var xpToNextLevel: Int {
        return level * 100
    }
    
    func addExperience(amount: Int) {
        xp += amount
        while xp >= xpToNextLevel {
            xp -= xpToNextLevel
            level += 1
        }
    }
    
    func addGold(amount: Int) {
        gold += amount
    }
}
