import SwiftUI

@main
struct BlazzerPalinApp: App {
    var body: some Scene {
        WindowGroup {
            BlazzerPalinRootFlow(configuration: .blazzerPalinPreset) {
                ContentView()
            }
        }
    }
}
