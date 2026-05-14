import SwiftUI

@main
struct OpostalApp: App {
    @StateObject private var store = AppStore.live()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .preferredColorScheme(store.colorScheme)
                .tint(Palette.accent)
        }
    }
}
