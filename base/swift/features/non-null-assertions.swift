func requireUpper(_ text: String?) -> String {
    text!.uppercased()
}

print(requireUpper("ada"))
// requireUpper(nil) traps at runtime with a fatal force-unwrap error.
