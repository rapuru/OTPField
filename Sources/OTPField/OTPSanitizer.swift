/// Cleans raw user input into a valid one-time code.
enum OTPSanitizer {
    /// Keeps only the digits 0-9 and cuts the result to `length`.
    static func sanitize(_ input: String, length: Int) -> String {
        let digits = input.filter { ("0"..."9").contains($0) && $0.isASCII }
        return String(digits.prefix(max(0, length)))
    }
}
