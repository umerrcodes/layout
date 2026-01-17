# SwiftUI Layout System Guide

This project demonstrates the fundamental concepts of app layout in SwiftUI, including safe areas, geometry readers, alignment, and scroll behavior.

## Project Structure

```
LayoutApp.swift          - Main app entry point
ContentView.swift        - Root view with navigation
SafeAreaExample.swift    - Safe area demonstrations
GeometryExample.swift    - GeometryReader examples
AlignmentExample.swift   - Alignment system examples
ScrollBehaviorExample.swift - Scroll behavior examples
```

## App Structure & Boilerplate

### 1. App Entry Point

```swift
@main
struct LayoutApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

**Key Concepts:**
- `@main` - Marks the entry point of your app
- `App` protocol - Replaces AppDelegate/SceneDelegate
- `WindowGroup` - Creates a window for your app
- `Scene` - Represents a window or scene in your app

### 2. View Hierarchy

```
App
 └── WindowGroup
      └── ContentView (Root View)
           └── NavigationStack
                └── Your Views
```

## Layout System Components

### 1. Safe Areas

Safe areas are regions of the screen that are not obscured by system UI elements:
- Notches (iPhone X and later)
- Status bar
- Home indicator
- Tab bars
- Navigation bars

#### Key Modifiers:

- **Default behavior**: Views automatically respect safe areas
- `.ignoresSafeArea()` - Extends view into safe areas
- `.safeAreaInset()` - Adds custom insets
- `geometry.safeAreaInsets` - Read safe area values

#### Example:
```swift
// Respects safe area (default)
Rectangle()
    .fill(Color.blue)

// Ignores safe area
Rectangle()
    .fill(Color.red)
    .ignoresSafeArea(.all, edges: .top)
```

### 2. Geometry Reader

`GeometryReader` provides access to container dimensions and safe area information.

#### Use Cases:
- Responsive layouts that adapt to screen size
- Positioning views relative to container
- Creating custom layouts
- Reading safe area insets

#### Example:
```swift
GeometryReader { geometry in
    VStack {
        Text("Width: \(geometry.size.width)")
        Text("Height: \(geometry.size.height)")
    }
    .frame(width: geometry.size.width, 
           height: geometry.size.height)
}
```

**Important Notes:**
- GeometryReader expands to fill available space
- Always specify `.frame()` to control size
- Use `geometry.size` for dimensions
- Use `geometry.safeAreaInsets` for safe area values

### 3. Alignment

Alignment controls how views are positioned relative to each other.

#### Types:

**Horizontal:**
- `.leading` - Left (LTR) or Right (RTL)
- `.center`
- `.trailing` - Right (LTR) or Left (RTL)

**Vertical:**
- `.top`
- `.center`
- `.bottom`

**Combined:**
- `.topLeading`, `.topCenter`, `.topTrailing`
- `.centerLeading`, `.center`, `.centerTrailing`
- `.bottomLeading`, `.bottomCenter`, `.bottomTrailing`

#### Stack Alignment:

```swift
// VStack - controls horizontal alignment
VStack(alignment: .leading) { ... }

// HStack - controls vertical alignment
HStack(alignment: .top) { ... }

// ZStack - controls both
ZStack(alignment: .topLeading) { ... }
```

#### Frame Alignment:

```swift
Text("Hello")
    .frame(maxWidth: .infinity, 
           maxHeight: .infinity, 
           alignment: .topLeading)
```

#### Custom Alignment Guides:

```swift
extension VerticalAlignment {
    private enum CustomAlignment: AlignmentID {
        static func defaultValue(in context: ViewDimensions) -> CGFloat {
            context[VerticalAlignment.center]
        }
    }
    static let customAlignment = VerticalAlignment(CustomAlignment.self)
}
```

### 4. Scroll Behavior

`ScrollView` provides scrolling functionality with various options.

#### Basic Usage:

```swift
// Vertical scroll (default)
ScrollView {
    VStack { ... }
}

// Horizontal scroll
ScrollView(.horizontal) {
    HStack { ... }
}

// Both axes
ScrollView([.horizontal, .vertical]) {
    ...
}
```

#### Key Modifiers:

- `.showsIndicators(true/false)` - Show/hide scroll indicators
- `.scrollTargetBehavior(.paging)` - Enable paging
- `.refreshable { }` - Pull to refresh
- `.scrollPosition()` - Track scroll position (iOS 17+)

#### Scroll Behaviors:

1. **Continuous Scrolling** (default)
   - Smooth, continuous scrolling

2. **Paging**
   - Snaps to pages
   ```swift
   .scrollTargetBehavior(.paging)
   ```

3. **Pull to Refresh**
   ```swift
   .refreshable {
       await refreshData()
   }
   ```

## Best Practices

### 1. Safe Areas
- ✅ Always respect safe areas by default
- ✅ Only ignore safe areas when necessary (full-screen content)
- ✅ Use `.safeAreaInset()` for custom UI elements

### 2. Geometry Reader
- ✅ Always constrain GeometryReader with `.frame()`
- ✅ Use for responsive layouts, not for simple positioning
- ⚠️ Be careful - it expands to fill space

### 3. Alignment
- ✅ Use semantic alignments (`.leading`/`.trailing` instead of `.left`/`.right`)
- ✅ Consider RTL languages
- ✅ Use frame alignment for precise positioning

### 4. Scroll Views
- ✅ Use appropriate scroll axes
- ✅ Consider hiding indicators for cleaner UI
- ✅ Use paging for card-based interfaces
- ✅ Implement pull-to-refresh for data views

## Common Layout Patterns

### 1. Full Screen Layout
```swift
ZStack {
    Color.blue
    Text("Full Screen")
}
.ignoresSafeArea()
```

### 2. Responsive Grid
```swift
GeometryReader { geometry in
    let columns = Int(geometry.size.width / 100)
    LazyVGrid(columns: Array(repeating: GridItem(), count: columns)) {
        ...
    }
}
```

### 3. Centered Content
```swift
ZStack {
    Color.gray.opacity(0.1)
    Text("Centered")
}
.frame(maxWidth: .infinity, maxHeight: .infinity)
```

### 4. Scrollable List with Header
```swift
ScrollView {
    VStack(alignment: .leading) {
        // Header
        Text("Header")
            .font(.largeTitle)
        
        // Content
        ForEach(items) { item in
            ...
        }
    }
    .padding()
}
```

## Running the Project

1. Open in Xcode
2. Select a simulator or device
3. Build and run (⌘R)
4. Navigate through examples to see each concept in action

## Additional Resources

- [Apple's SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SwiftUI Layout System](https://developer.apple.com/videos/play/wwdc2020/10031/)
