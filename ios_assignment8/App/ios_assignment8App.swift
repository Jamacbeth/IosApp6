//
//  ios_assignment8App.swift
//  ios_assignment8
//
//  Created by Jake on 2026-07-15.
//
import SwiftUI
import FirebaseCore
import FirebaseFirestore

@main
struct ios_assignment8App: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            EmployeeListView()
        }
    }
}
