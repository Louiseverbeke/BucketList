//
//  DetailView.swift
//  BucketList
//
//  Created by Louise Verbeke on 13/04/2026.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State var goal: Goal 
    @State private var title = ""
    @State private var notes = ""
    @State private var completed = false
    @State private var completedOn = Date()
    var body: some View {
        VStack(alignment: .leading) {
            Text("Goal:")
                .fontWeight(.bold)
            TextField("goal", text: $title)
                .textFieldStyle(.roundedBorder)
                .overlay{
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
            Text("Notes:")
                .fontWeight(.bold)
            TextField("notes", text: $notes, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .overlay{
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
            Toggle("Completed?", isOn: $completed)
                .fontWeight(.bold)
            
            if completed{
                DatePicker("Completed on:", selection: $completedOn, displayedComponents: .date)
                    .fontWeight(.bold)
            }
            Spacer()
        }
        .font(.title2)
        .padding(.horizontal)
        .onAppear{
            title = goal.title
            notes = goal.notes
            completed = goal.completed
            completedOn = goal.completedOn
        }
        .navigationBarBackButtonHidden()
        .toolbar{
            ToolbarItem(placement: .cancellationAction) {
                Button("", systemImage: "xmark"){
                    dismiss()
                }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm){
                    goal.title = title
                    goal.notes = notes
                    goal.completed = completed
                    goal.completedOn = completedOn
                    modelContext.insert(goal)
                    guard let _ = try? modelContext.save() else {
                        print("ERROR")
                        return
                    }
                    dismiss()
                }
            }
        }
    }
}
#Preview {
    NavigationStack{
        DetailView(goal: Goal(title: "Fix Healthcare", notes: "Pretty tough, but is awesome", completed: false, completedOn: Date()))
    }
}
