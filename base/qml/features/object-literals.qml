import QtQuick

QtObject {
    function makeUserGreeting(): string {
        const user = {
            name: "Ada",
            role: "admin",
            greet() { return "Hello, " + this.name }
        }
        return user.greet()
    }

    readonly property string message: makeUserGreeting()
}
