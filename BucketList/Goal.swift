//
//  Goal.swift
//  BucketList
//
//  Created by Louise Verbeke on 13/04/2026.
//
import Foundation
import SwiftData

@Model //Makes things way simpler
class Goal{
    var title: String
    var notes: String
    var completed: Bool
    var completedOn = Date()
    
    init(title: String, notes: String, completed: Bool, completedOn: Date = Date()) {
        self.title = title
        self.notes = notes
        self.completed = completed
        self.completedOn = completedOn
    }
    convenience init() {
        self.init(title: "", notes: "", completed: false)
    }
}
extension Goal{
    @MainActor
    static var preview: ModelContainer{
        let container = try! ModelContainer(for: Goal.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(Goal(title: "Dive the Great barrier Reef", notes: "Need scuba certification first", completed: false, completedOn: Date()))
        container.mainContext.insert(Goal(title: "Become Scuba Certified", notes: "East Coast Divers is in Brookline, MA that can do this", completed: true, completedOn: Date()))
        container.mainContext.insert(Goal(title: "Hike the Great Wall", notes: "Maybe during study abroad", completed: true, completedOn: Date()))
        container.mainContext.insert(Goal(title: "Safari to Kenya", notes: "Try to schedule something during the Great Migration", completed: false, completedOn: Date()))
        container.mainContext.insert(Goal(title: "Hike Machu Picchu", notes: "Learning to surf in Lima might also be cool", completed: false, completedOn: Date()))
        
        return container
    }
}
