import Foundation

func bridgedLength(_ text: String) -> Int {
    (text as NSString).length
}

func bridgedUpper(_ text: String) -> String {
    (text as NSString).uppercased
}

print(bridgedLength("hello"), bridgedUpper("hello"))
