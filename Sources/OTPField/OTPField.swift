import SwiftUI

/// A one-time code input that shows one box per digit.
///
/// A single transparent text field sits over the boxes, so paste, delete
/// and iOS SMS autofill go through the system text field.
public struct OTPField: View {
    @Binding private var code: String
    @FocusState private var isFocused: Bool
    @State private var lastCompleted: String?

    private let length: Int
    private let accentColor: Color
    private let onComplete: (String) -> Void

    /// - Parameters:
    ///   - code: The entered code. Only digits are kept.
    ///   - length: Number of digits. Values below 1 are treated as 1.
    ///   - accentColor: Border color of the active box.
    ///   - onComplete: Called once each time a full code is entered.
    public init(
        code: Binding<String>,
        length: Int = 6,
        accentColor: Color = .accentColor,
        onComplete: @escaping (String) -> Void = { _ in }
    ) {
        self._code = code
        self.length = max(1, length)
        self.accentColor = accentColor
        self.onComplete = onComplete
    }

    public var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<length, id: \.self) { index in
                box(at: index)
            }
        }
        .accessibilityHidden(true)
        .overlay(inputField)
        .onChange(of: code) { newValue in
            handleChange(newValue)
        }
    }

    private var inputField: some View {
        TextField("", text: $code)
            .textFieldStyle(.plain)
            .foregroundColor(.clear)
            .tint(.clear)
            .focused($isFocused)
            #if os(iOS)
            .keyboardType(.numberPad)
            .textContentType(.oneTimeCode)
            #endif
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
            .onTapGesture { isFocused = true }
            .accessibilityLabel(Text("One-time code, \(length) digits"))
    }

    private func box(at index: Int) -> some View {
        let isActive = isFocused && index == min(code.count, length - 1)

        return Text(digit(at: index))
            .font(.title2.monospacedDigit().weight(.semibold))
            .frame(maxWidth: 48, minHeight: 56)
            .frame(maxWidth: .infinity)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        isActive ? accentColor : Color.secondary.opacity(0.4),
                        lineWidth: isActive ? 2 : 1
                    )
            )
    }

    private func digit(at index: Int) -> String {
        let digits = Array(code)
        return index < digits.count ? String(digits[index]) : ""
    }

    private func handleChange(_ newValue: String) {
        let clean = OTPSanitizer.sanitize(newValue, length: length)
        if clean != newValue {
            // Triggers onChange again with the clean value.
            code = clean
            return
        }
        guard clean.count == length else {
            lastCompleted = nil
            return
        }
        if clean != lastCompleted {
            lastCompleted = clean
            onComplete(clean)
        }
    }
}
