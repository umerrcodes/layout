import SwiftUI

/**
 * Main App Entry Point
 * 
 * This is the root of your SwiftUI application.
 * The @main attribute marks this as the entry point.
 * 
 * App Structure:
 * - App: The main app protocol (replaces AppDelegate/SceneDelegate)
 * - WindowGroup: Creates a window for your app
 * - ContentView: Your root view
 */
@main
struct LayoutApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
