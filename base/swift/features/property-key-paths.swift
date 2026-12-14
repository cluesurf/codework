struct User {
    let name: String
    let age: Int
}

func pluck<T, V>(_ items: [T], _ path: KeyPath<T, V>) -> [V] {
    items.map { $0[keyPath: path] }
}

let users = [User(name: "Ada", age: 30), User(name: "Lin", age: 25)]
let namePath = \User.name
print(pluck(users, namePath))
