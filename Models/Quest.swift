import Foundation

enum QuestDifficulty: String, Codable, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
    
    var xpReward: Int {
        switch self {
        case .easy: return 10
        case .medium: return 30
        case .hard: return 100
        }
    }
    
    var goldReward: Int {
        switch self {
        case .easy: return 5
        case .medium: return 20
        case .hard: return 60
        }
    }
}

struct Quest: Identifiable, Codable {
    var id = UUID()
    var title: String
    var difficulty: QuestDifficulty
    var isCompleted: Bool = false
}
