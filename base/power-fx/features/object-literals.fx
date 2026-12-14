// Inline record literal with typed properties (no class declaration required)
UserRecord := Type(
    {
        name: Text,
        role: Text
    }
);

user = {
    name: "Ada",
    role: "admin"
};

// Power Fx pairs data record literals with pure functions over the record shape
greet(person: UserRecord): Text =
    $"Hello, {person.name}";

greeting = greet(user); // "Hello, Ada"
userRole = user.role;   // "admin"
