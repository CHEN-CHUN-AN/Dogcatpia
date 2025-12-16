//
//  DogcatpiaApp.swift
//  Dogcatpia
//
//  Created by 訪客使用者 on 2025/12/16.
//

import SwiftUI
import SwiftData

@main
struct DogcatpiaApp: App {
    @State private var showDashboard = false

    init() {
        NotificationService.shared.requestPermission()
    }

    var body: some Scene {
        WindowGroup {
            if showDashboard {
                DashboardView()
            } else {
                WelcomeView(onStart: { showDashboard = true })
            }
        }
        .modelContainer(for: [EnvironmentRecord.self, TodoItem.self, DiaryEntry.self])
    }
}
