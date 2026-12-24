# OTPField

A small SwiftUI one-time code input with no dependencies.

- One box per digit, any length
- Supports paste and SMS autofill on iOS
- Ignores anything that isn't a digit
- Calls you back when the code is complete

## Requirements

iOS 15+ or macOS 12+, Swift 5.7+

## Install

In Xcode, choose **File > Add Package Dependencies** and paste this repository's URL.

## Usage

```swift
import SwiftUI
import OTPField

struct VerifyView: View {
    @State private var code = ""

    var body: some View {
        OTPField(code: $code, length: 6) { fullCode in
            print("Verify", fullCode)
        }
        .padding()
    }
}
```

Change the active box color with `accentColor`:

```swift
OTPField(code: $code, length: 4, accentColor: .green)
```

## Contributing

Issues and pull requests are welcome. Please run `swift test` before opening a pull request.

## License

MIT. See [LICENSE](LICENSE).
