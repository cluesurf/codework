let badge = "\u{03BB} \u{1F680}"
let scalars = badge.unicodeScalars.map {
    "0x" + String($0.value, radix: 16, uppercase: true)
}
print(badge)
print(scalars)
