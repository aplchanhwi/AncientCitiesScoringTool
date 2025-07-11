//
//  AncientCitiesScoringToolApp.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/12/25.
//

import SwiftUI

@main
struct AncientCitiesScoringToolApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
