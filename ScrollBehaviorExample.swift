import SwiftUI

/**
 * Scroll Behavior Example
 * 
 * ScrollView provides scrolling behavior with various options:
 * - Scroll axes (vertical, horizontal, both)
 * - Scroll indicators
 * - Scroll position tracking
 * - Scroll to specific positions
 * - Paging behavior
 */
struct ScrollBehaviorExample: View {
    @State private var scrollPosition: CGFloat = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Example 1: Basic vertical scroll
                VStack(alignment: .leading, spacing: 10) {
                    Text("1. Basic Vertical Scroll")
                        .font(.headline)
                    Text("Default ScrollView behavior")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    VStack(spacing: 10) {
                        ForEach(1...10, id: \.self) { index in
                            Rectangle()
                                .fill(Color.blue.opacity(0.3))
                                .frame(height: 80)
                                .overlay(Text("Item \(index)"))
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 2: Horizontal scroll
                VStack(alignment: .leading, spacing: 10) {
                    Text("2. Horizontal Scroll")
                        .font(.headline)
                    Text("ScrollView with horizontal axis")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ScrollView(.horizontal, showsIndicators: true) {
                        HStack(spacing: 15) {
                            ForEach(1...10, id: \.self) { index in
                                Rectangle()
                                    .fill(Color.green.opacity(0.5))
                                    .frame(width: 150, height: 100)
                                    .overlay(Text("Card \(index)"))
                                    .cornerRadius(10)
                            }
                        }
                        .padding()
                    }
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 3: Scroll with indicators hidden
                VStack(alignment: .leading, spacing: 10) {
                    Text("3. Hidden Scroll Indicators")
                        .font(.headline)
                    Text("ScrollView without visible indicators")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 10) {
                            ForEach(1...8, id: \.self) { index in
                                Rectangle()
                                    .fill(Color.purple.opacity(0.3))
                                    .frame(height: 70)
                                    .overlay(Text("Hidden Indicators \(index)"))
                                    .cornerRadius(8)
                            }
                        }
                        .padding()
                    }
                    .frame(height: 300)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 4: Scroll position tracking
                VStack(alignment: .leading, spacing: 10) {
                    Text("4. Scroll Position Tracking")
                        .font(.headline)
                    Text("Using GeometryReader to track scroll")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(1...15, id: \.self) { index in
                                GeometryReader { geometry in
                                    Rectangle()
                                        .fill(
                                            Color(
                                                red: Double(index) / 15.0,
                                                green: 0.5,
                                                blue: 1.0 - Double(index) / 15.0
                                            )
                                        )
                                        .frame(height: 60)
                                        .overlay(
                                            Text("Item \(index)")
                                                .foregroundColor(.white)
                                        )
                                        .cornerRadius(8)
                                        .onAppear {
                                            // Track when items appear
                                        }
                                }
                                .frame(height: 60)
                            }
                        }
                        .padding()
                    }
                    .frame(height: 300)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 5: Paging scroll
                VStack(alignment: .leading, spacing: 10) {
                    Text("5. Paging Scroll")
                        .font(.headline)
                    Text("ScrollView with paging behavior")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ScrollView(.horizontal) {
                        HStack(spacing: 0) {
                            ForEach(1...5, id: \.self) { index in
                                Rectangle()
                                    .fill(
                                        Color(
                                            hue: Double(index) / 5.0,
                                            saturation: 0.8,
                                            brightness: 0.9
                                        )
                                    )
                                    .frame(width: UIScreen.main.bounds.width - 40, height: 200)
                                    .overlay(
                                        VStack {
                                            Text("Page \(index)")
                                                .font(.largeTitle)
                                                .foregroundColor(.white)
                                        }
                                    )
                            }
                        }
                    }
                    .scrollTargetBehavior(.paging)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 6: Scroll with refresh
                VStack(alignment: .leading, spacing: 10) {
                    Text("6. Pull to Refresh")
                        .font(.headline)
                    Text("Using refreshable modifier")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(1...10, id: \.self) { index in
                                Rectangle()
                                    .fill(Color.orange.opacity(0.3))
                                    .frame(height: 80)
                                    .overlay(Text("Pull down to refresh"))
                                    .cornerRadius(8)
                            }
                        }
                        .padding()
                    }
                    .frame(height: 300)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                    .refreshable {
                        // Simulate refresh
                        try? await Task.sleep(nanoseconds: 1_000_000_000)
                    }
                }
                .padding()
            }
            .padding()
        }
        .navigationTitle("Scroll Behavior")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ScrollBehaviorExample()
    }
}
