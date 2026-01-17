# SwiftUI Layout Quick Reference

## App Structure Boilerplate

```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

## Safe Areas

```swift
// Default (respects safe area)
View()

// Ignore safe area
View().ignoresSafeArea(.all, edges: .top)

// Custom safe area inset
View().safeAreaInset(edge: .bottom) {
    CustomView()
}

// Read safe area
GeometryReader { geometry in
    let top = geometry.safeAreaInsets.top
    let bottom = geometry.safeAreaInsets.bottom
}
```

## Geometry Reader

```swift
GeometryReader { geometry in
    // Access size
    let width = geometry.size.width
    let height = geometry.size.height
    
    // Access safe area
    let safeTop = geometry.safeAreaInsets.top
    
    // Use for responsive layouts
    View()
        .frame(width: width * 0.5)
}
.frame(height: 200) // Always constrain!
```

## Alignment

```swift
// VStack - horizontal alignment
VStack(alignment: .leading) { ... }

// HStack - vertical alignment
HStack(alignment: .top) { ... }

// ZStack - both
ZStack(alignment: .topLeading) { ... }

// Frame alignment
View()
    .frame(maxWidth: .infinity, 
           alignment: .trailing)
```

## Scroll Behavior

```swift
// Vertical (default)
ScrollView {
    VStack { ... }
}

// Horizontal
ScrollView(.horizontal) {
    HStack { ... }
}

// Hide indicators
ScrollView(showsIndicators: false) { ... }

// Paging
ScrollView(.horizontal) {
    ...
}.scrollTargetBehavior(.paging)

// Pull to refresh
ScrollView {
    ...
}.refreshable {
    await refresh()
}
```

## Common Patterns

### Full Screen
```swift
ZStack {
    Color.blue
    Content()
}.ignoresSafeArea()
```

### Responsive Width
```swift
GeometryReader { geometry in
    View()
        .frame(width: geometry.size.width * 0.8)
}
```

### Centered Content
```swift
View()
    .frame(maxWidth: .infinity, 
           maxHeight: .infinity)
```
