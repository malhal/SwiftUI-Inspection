# SwiftUI-Inspection

Inspection gives you the UIKit and AppKit views behind SwiftUI views, safely and in a Swifty way. It's based on [`SwiftUI-Inspect`](https://github.com/quintschaf/SwiftUI-Inspect) by Quintschaf, which was inspired by [`SwiftUI-Introspect`](https://github.com/siteline/SwiftUI-Introspect).

## `PlatformSuperview`

`PlatformSuperview` is a container that finds the nearest superview of the type you ask for, on iOS and macOS, and shows its content with it. Its content is hosted in its own hosting view (a `UIHostingController` on iOS, an `NSHostingView` on macOS), so the content's views really are subviews of the found view, and the content gets the environment as usual.

```swift
ScrollView {
    PlatformSuperview(of: UIScrollView.self) { scrollView in
        content
            .onAppear {
                scrollView.keyboardDismissMode = .interactively
            }
    }
}
```

The content isn't shown until the view is in a window that has a superview of that type, so if SwiftUI stops using that platform view, the content isn't shown.

On macOS it uses an `NSHostingView` rather than an `NSHostingController`, because a hosting controller takes first responder back from the views around it.

## macOS: `inspect`

On macOS, call `inspect` on a SwiftUI control to get its AppKit view. It adds a view in the background and looks for a view of the right type with the same frame.

| SwiftUI | AppKit |
| --- | --- |
| TextField | NSTextField |
| TextEditor | NSTextView |
| ScrollView | NSScrollView |
| List | NSTableView |
| Button | NSButton |
| Toggle | NSButton |
| Slider | NSSlider |
| Stepper | NSStepper |
| DatePicker | NSDatePicker |
| Picker (`.segmented` style, via `inspectSegmentedControl`) | NSSegmentedControl |
| ColorPicker | NSColorWell |

On macOS 27, SwiftUI draws `Button`, `Toggle` and `Slider` itself instead of using AppKit controls, so `inspect` doesn't call its closure for them.

```swift
TextField("Placeholder", text: $text)
    .inspect { textField in
        textField.focusRingType = .none
    }
```

**Please note that this might break in future SwiftUI releases.** If SwiftUI stops using the AppKit view being looked for, `inspect` doesn't call its closure.

## Usage in production

Inspection follows these rules:
- It never uses private APIs.
- It never force casts to the UIKit or AppKit types.

## Install

### SwiftPM
```
https://github.com/malhal/SwiftUI-Inspection.git
```

## Special Thanks

Thanks to Quintschaf for [`SwiftUI-Inspect`](https://github.com/quintschaf/SwiftUI-Inspect), and to Siteline, Loïs Di Qual and all the other contributors of [`SwiftUI-Introspect`](https://github.com/siteline/SwiftUI-Introspect) for a lot of inspiration.
