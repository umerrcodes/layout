import SwiftUI

/**
 * ContentView - Root View
 * 
 * This is the main view of your app. It typically contains:
 * - Navigation structure
 * - Tab bars
 * - Main content
 * 
 * Layout Hierarchy:
 * App -> WindowGroup -> ContentView -> Your Views
 */
struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Layout Concepts") {
                    NavigationLink("Safe Areas", destination: SafeAreaExample())
                    NavigationLink("Geometry Reader", destination: GeometryExample())
                    NavigationLink("Alignment", destination: AlignmentExample())
                    NavigationLink("Scroll Behavior", destination: ScrollBehaviorExample())
                }
            }
            .navigationTitle("Layout System")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    ContentView()
}
