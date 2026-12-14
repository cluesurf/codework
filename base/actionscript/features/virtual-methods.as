package demo {
    public class Animal {
        public function sound():String { return "..."; }
    }
    public class Dog extends Animal {
        public override function sound():String { return "woof"; }
    }
    public class Cat extends Animal {
        public override function sound():String { return "meow"; }
    }
}
