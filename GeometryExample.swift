import SwiftUI

/**
 * Geometry Reader Example
 * 
 * GeometryReader provides access to:
 * - Size of the parent container
 * - Safe area insets
 * - Coordinate space information
 * 
 * Use it when you need to:
 * - Create responsive layouts
 * - Position views relative to container size
 * - Implement custom layouts
 */
struct GeometryExample: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Example 1: Basic GeometryReader
                VStack(alignment: .leading, spacing: 10) {
                    Text("1. Basic GeometryReader")
                        .font(.headline)
                    Text("Access container size")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    GeometryReader { geometry in
                        VStack {
                            Text("Width: \(Int(geometry.size.width))")
                            Text("Height: \(Int(geometry.size.height))")
                        }
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .background(Color.blue.opacity(0.3))
                        .cornerRadius(10)
                    }
                    .frame(height: 100)
                }
                .padding()
                
                // Example 2: Responsive layout
                VStack(alignment: .leading, spacing: 10) {
                    Text("2. Responsive Layout")
                        .font(.headline)
                    Text("Adapts to container size")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    GeometryReader { geometry in
                        HStack(spacing: 0) {
                            // Left section - 30% width
                            Rectangle()
                                .fill(Color.red.opacity(0.5))
                                .frame(width: geometry.size.width * 0.3)
                            
                            // Right section - 70% width
                            Rectangle()
                                .fill(Color.blue.opacity(0.5))
                                .frame(width: geometry.size.width * 0.7)
                        }
                        .cornerRadius(10)
                    }
                    .frame(height: 150)
                }
                .padding()
                
                // Example 3: Centered content
                VStack(alignment: .leading, spacing: 10) {
                    Text("3. Centered Content")
                        .font(.headline)
                    Text("Using geometry to center views")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    GeometryReader { geometry in
                        Circle()
                            .fill(Color.green.opacity(0.5))
                            .frame(width: min(geometry.size.width, geometry.size.height) * 0.8,
                                   height: min(geometry.size.width, geometry.size.height) * 0.8)
                            .position(x: geometry.size.width / 2,
                                     y: geometry.size.height / 2)
                    }
                    .frame(height: 200)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 4: Safe area insets from geometry
                VStack(alignment: .leading, spacing: 10) {
                    Text("4. Safe Area from Geometry")
                        .font(.headline)
                    Text("Reading safe area insets")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    GeometryReader { geometry in
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Available Width: \(Int(geometry.size.width))")
                            Text("Available Height: \(Int(geometry.size.height))")
                            Text("Safe Top: \(Int(geometry.safeAreaInsets.top))")
                            Text("Safe Bottom: \(Int(geometry.safeAreaInsets.bottom))")
                            Text("Usable Height: \(Int(geometry.size.height - geometry.safeAreaInsets.top - geometry.safeAreaInsets.bottom))")
                        }
                        .padding()
                        .frame(width: geometry.size.width,
                               height: geometry.size.height,
                               alignment: .topLeading)
                        .background(Color.purple.opacity(0.2))
                        .cornerRadius(10)
                    }
                    .frame(height: 150)
                }
                .padding()
                
                // Example 5: Coordinate spaces
                VStack(alignment: .leading, spacing: 10) {
                    Text("5. Coordinate Spaces")
                        .font(.headline)
                    Text("Using named coordinate spaces")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    GeometryReader { geometry in
                        ZStack {
                            Rectangle()
                                .fill(Color.orange.opacity(0.3))
                                .cornerRadius(10)
                            
                            // Position relative to container
                            Circle()
                                .fill(Color.red)
                                .frame(width: 30, height: 30)
                                .position(x: geometry.size.width * 0.25,
                                         y: geometry.size.height * 0.5)
                            
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 30, height: 30)
                                .position(x: geometry.size.width * 0.75,
                                         y: geometry.size.height * 0.5)
                        }
                    }
                    .frame(height: 100)
                }
                .padding()
            }
            .padding()
        }
        .navigationTitle("Geometry Reader")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        GeometryExample()
    }
}
