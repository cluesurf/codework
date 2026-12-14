class Main {
    static function main() {
        var user:{name:String, role:String, greet:() -> String} = null;
        user = {
            name: "Ada",
            role: "admin",
            greet: () -> 'Hello, ${user.name}',
        };
        trace(user.greet());
        trace(user.role);
    }
}
