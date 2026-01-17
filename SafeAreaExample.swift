import SwiftUI

/**
 * Safe Area Example
 * 
 * Safe areas are the regions of the screen that are not obscured by:
 * - Notches (iPhone X and later)
 * - Status bar
 * - Home indicator
 * - Tab bars
 * - Navigation bars
 * 
 * SwiftUI automatically respects safe areas, but you can control this behavior.
 */
struct SafeAreaExample: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Example 1: Default behavior (respects safe area)
                VStack(alignment: .leading, spacing: 10) {
                    Text("1. Default Safe Area")
                        .font(.headline)
                    Text("This view automatically respects safe areas")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Rectangle()
                        .fill(Color.blue.opacity(0.3))
                        .frame(height: 100)
                        .overlay(Text("Safe Area Respected"))
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                
                // Example 2: Ignoring safe area
                VStack(alignment: .leading, spacing: 10) {
                    Text("2. Ignoring Safe Area")
                        .font(.headline)
                    Text("This view extends into safe areas")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Rectangle()
                        .fill(Color.red.opacity(0.3))
                        .frame(height: 100)
                        .overlay(Text("Extends to Edges"))
                        .ignoresSafeArea(.all, edges: .top)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                
                // Example 3: Custom safe area insets
                VStack(alignment: .leading, spacing: 10) {
                    Text("3. Custom Safe Area Insets")
                        .font(.headline)
                    Text("Using safeAreaInset modifier")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Rectangle()
                        .fill(Color.green.opacity(0.3))
                        .frame(height: 100)
                        .overlay(Text("With Custom Insets"))
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                .safeAreaInset(edge: .bottom) {
                    Rectangle()
                        .fill(Color.orange)
                        .frame(height: 50)
                        .overlay(Text("Custom Bottom Inset"))
                }
                
                // Example 4: Reading safe area insets
                VStack(alignment: .leading, spacing: 10) {
                    Text("4. Reading Safe Area Values")
                        .font(.headline)
                    
                    GeometryReader { geometry in
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Top: \(Int(geometry.safeAreaInsets.top))")
                            Text("Bottom: \(Int(geometry.safeAreaInsets.bottom))")
                            Text("Leading: \(Int(geometry.safeAreaInsets.leading))")
                            Text("Trailing: \(Int(geometry.safeAreaInsets.trailing))")
                        }
                        .padding()
                        .background(Color.purple.opacity(0.2))
                        .cornerRadius(10)
                    }
                    .frame(height: 120)
                }
                .padding()
            }
            .padding()
        }
        .navigationTitle("Safe Areas")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SafeAreaExample()
    }
}
