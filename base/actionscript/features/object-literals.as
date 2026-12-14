package demo {
    public class Objects {
        public static function main():void {
            var user:Object = {
                name: "Ada",
                role: "admin",
                greet: function():String { return "Hello, " + this.name; }
            };
            trace(user.greet()); // Hello, Ada
        }
    }
}
