//
//  BucketListView.swift
//  BucketList
//
//  Created by Louise Verbeke on 13/04/2026.
//
import SwiftUI
import SwiftData

struct BucketListView: View {
    @Query var goals: [Goal]
    @State private var sheetIsPresented = false
    @Environment(\.modelContext) var modelContext
    @State private var selectedSegment: Segments = .all
    enum Segments: String, CaseIterable{
        case all = "All"
        case completed = "Completed"
        case open = "Open"
    }
    var filteredGoals: [Goal]{ //Look over
        switch selectedSegment {
        case .all:
            return goals
        case .completed:
            return goals.filter{$0.completed}
        case .open:
            return goals.filter{!$0.completed}
        }
    }
    var body: some View {
        NavigationStack{
            Picker("", selection: $selectedSegment) {
                ForEach(Segments.allCases, id: \.self) { segment in
                    Text(segment.rawValue)
                }
            }
            .pickerStyle(.segmented)
            List(filteredGoals){ goal in
                NavigationLink{
                    DetailView(goal: goal)
                }
                label:{
                    HStack{
                        if(!goal.completed){
                            Image(systemName: "square")
                        } else {
                            Image(systemName: "checkmark.square")
                        }
                        Text(goal.title)
                            .font(.title2)
                    }
                }
                .swipeActions {
                    Button("", systemImage: "trash", role: .destructive){
                        modelContext.delete(goal)
                        guard let _ = try? modelContext.save() else {
                            print("Failed to delete")
                            return
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("BucketList:")
            .toolbar{
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "plus") {
                        sheetIsPresented = true
                    }
                }
            }
        }
        .sheet(isPresented: $sheetIsPresented) {
            NavigationStack{
                DetailView(goal: Goal())
            }
        }
   
    }
}
#Preview {
    BucketListView()
        .modelContainer(Goal.preview)
}
