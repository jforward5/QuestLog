import SwiftUI

struct AddQuestView: View {
    @Environment(\\.dismiss) var dismiss
    @ObservedObject var viewModel: QuestViewModel
    
    @State private var title = ""
    @State private var difficulty: QuestDifficulty = .easy
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Quest Details")) {
                    TextField("Quest Name", text: $title)
                    Picker("Difficulty", selection: $difficulty) {
                        ForEach(QuestDifficulty.allCases, id: \\.self) { diff in
                            Text(diff.rawValue).tag(diff)
                        }
                    }
                }
                
                Section {
                    Button("Embark on Quest") {
                        if !title.isEmpty {
                            viewModel.addQuest(title: title, difficulty: difficulty)
                            dismiss()
                        }
                    }
                    .disabled(title.isEmpty)
                }
            }
            .navigationTitle("New Quest")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
