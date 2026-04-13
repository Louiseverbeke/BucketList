//
//  BucketListApp.swift
//  BucketList
//
//  Created by Louise Verbeke on 13/04/2026.
//
import SwiftUI
import SwiftData

@main
struct BucketListApp: App {
    var body: some Scene {
        WindowGroup {
            BucketListView()
                .modelContainer(for: Goal.self)
        }
    }
    init(){
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
    }
}
