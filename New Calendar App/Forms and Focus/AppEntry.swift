//
//  Untitled.swift
//  New Calendar App
//
//  Created by Adewunmi Banjoko on 5/4/26.
//

import SwiftUI

@main
struct AppEntry: App {
    @StateObject var store = Store()
    var body: some Scene {
        WindowGroup {
            ContactsListView()
                .environmentObject(store)
        }
    }
}
