// Formatting category via Swift extension on String
extension String {
    func shouted() -> String {
        uppercased() + "!"
    }
}

print("hello".shouted())
print("ready".shouted())
