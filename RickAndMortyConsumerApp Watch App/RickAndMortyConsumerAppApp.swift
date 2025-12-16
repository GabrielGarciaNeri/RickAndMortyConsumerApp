

import SwiftUI

@main
struct rick_and_morty_characters_Watch_AppApp: App {
    @StateObject private var store = CharactersStore()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                CharactersGridView()
            }
            .environmentObject(store)
            .task {                           
                await store.initialLoad()
            }
        }
    }
}
