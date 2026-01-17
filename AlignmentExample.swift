import SwiftUI

/**
 * Alignment Example
 * 
 * Alignment controls how views are positioned relative to each other.
 * 
 * Types:
 * - Horizontal: leading, center, trailing
 * - Vertical: top, center, bottom
 * - Combined: topLeading, topCenter, topTrailing, etc.
 */
struct AlignmentExample: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Example 1: VStack alignment
                VStack(alignment: .leading, spacing: 10) {
                    Text("1. VStack Horizontal Alignment")
                        .font(.headline)
                    Text("Controls horizontal positioning in vertical stack")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Group {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Leading")
                            Rectangle()
                                .fill(Color.red.opacity(0.5))
                                .frame(width: 100, height: 30)
                        }
                        
                        VStack(alignment: .center, spacing: 5) {
                            Text("Center")
                            Rectangle()
                                .fill(Color.blue.opacity(0.5))
                                .frame(width: 100, height: 30)
                        }
                        
                        VStack(alignment: .trailing, spacing: 5) {
                            Text("Trailing")
                            Rectangle()
                                .fill(Color.green.opacity(0.5))
                                .frame(width: 100, height: 30)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 2: HStack alignment
                VStack(alignment: .leading, spacing: 10) {
                    Text("2. HStack Vertical Alignment")
                        .font(.headline)
                    Text("Controls vertical positioning in horizontal stack")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Group {
                        HStack(alignment: .top, spacing: 10) {
                            Text("Top")
                            Rectangle()
                                .fill(Color.red.opacity(0.5))
                                .frame(width: 30, height: 100)
                        }
                        
                        HStack(alignment: .center, spacing: 10) {
                            Text("Center")
                            Rectangle()
                                .fill(Color.blue.opacity(0.5))
                                .frame(width: 30, height: 100)
                        }
                        
                        HStack(alignment: .bottom, spacing: 10) {
                            Text("Bottom")
                            Rectangle()
                                .fill(Color.green.opacity(0.5))
                                .frame(width: 30, height: 100)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 3: ZStack alignment
                VStack(alignment: .leading, spacing: 10) {
                    Text("3. ZStack Alignment")
                        .font(.headline)
                    Text("Controls positioning of overlapping views")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Group {
                        ZStack(alignment: .topLeading) {
                            Rectangle()
                                .fill(Color.blue.opacity(0.3))
                                .frame(width: 150, height: 100)
                            Text("Top Leading")
                                .padding(5)
                                .background(Color.white)
                        }
                        
                        ZStack(alignment: .center) {
                            Rectangle()
                                .fill(Color.blue.opacity(0.3))
                                .frame(width: 150, height: 100)
                            Text("Center")
                                .padding(5)
                                .background(Color.white)
                        }
                        
                        ZStack(alignment: .bottomTrailing) {
                            Rectangle()
                                .fill(Color.blue.opacity(0.3))
                                .frame(width: 150, height: 100)
                            Text("Bottom Trailing")
                                .padding(5)
                                .background(Color.white)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 4: Frame alignment
                VStack(alignment: .leading, spacing: 10) {
                    Text("4. Frame Alignment")
                        .font(.headline)
                    Text("Align content within a frame")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Group {
                        Rectangle()
                            .fill(Color.purple.opacity(0.2))
                            .frame(width: 200, height: 80)
                            .overlay(
                                Text("Top Leading")
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                            )
                        
                        Rectangle()
                            .fill(Color.purple.opacity(0.2))
                            .frame(width: 200, height: 80)
                            .overlay(
                                Text("Center")
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                            )
                        
                        Rectangle()
                            .fill(Color.purple.opacity(0.2))
                            .frame(width: 200, height: 80)
                            .overlay(
                                Text("Bottom Trailing")
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                            )
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
                
                // Example 5: Custom alignment guides
                VStack(alignment: .leading, spacing: 10) {
                    Text("5. Custom Alignment Guides")
                        .font(.headline)
                    Text("Creating custom alignment points")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    // Custom alignment guide
                    HStack(alignment: .customAlignment, spacing: 20) {
                        VStack {
                            Rectangle()
                                .fill(Color.orange.opacity(0.5))
                                .frame(width: 60, height: 100)
                            Text("Tall")
                        }
                        .alignmentGuide(.customAlignment) { d in
                            d[VerticalAlignment.center]
                        }
                        
                        VStack {
                            Rectangle()
                                .fill(Color.orange.opacity(0.5))
                                .frame(width: 60, height: 40)
                            Text("Short")
                        }
                        .alignmentGuide(.customAlignment) { d in
                            d[VerticalAlignment.center]
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
            }
            .padding()
        }
        .navigationTitle("Alignment")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Custom alignment guide
extension VerticalAlignment {
    private enum CustomAlignment: AlignmentID {
        static func defaultValue(in context: ViewDimensions) -> CGFloat {
            context[VerticalAlignment.center]
        }
    }
    
    static let customAlignment = VerticalAlignment(CustomAlignment.self)
}

#Preview {
    NavigationStack {
        AlignmentExample()
    }
}
