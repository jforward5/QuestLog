import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = QuestViewModel()
    @State private var showingAddQuest = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                VStack(spacing: 20) {
                    StatsView(player: viewModel.player)
                    
                    List {
                        Section(header: Text("Active Quests")) {
                            ForEach(viewModel.quests.filter { !$0.isCompleted }) { quest in
                                QuestRowView(quest: quest, onToggle: {
                                    viewModel.toggleQuest(quest: quest)
                                })
                            }
                            .onDelete(perform: viewModel.deleteQuest)
                        }
                        
                        Section(header: Text("Completed")) {
                            ForEach(viewModel.quests.filter { $0.isCompleted }) { quest in
                                QuestRowView(quest: quest, onToggle: {
                                    viewModel.toggleQuest(quest: quest)
                                })
                            }
                            .onDelete(perform: viewModel.deleteQuest)
                        }
                    }
                    .listStyle(InsetGroupedListStyle())
                }
            }
            .navigationTitle("QuestLog")
            .toolbar {
                Button(action: { showingAddQuest = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
            .sheet(isPresented: $showingAddQuest) {
                AddQuestView(viewModel: viewModel)
            }
        }
    }
}
