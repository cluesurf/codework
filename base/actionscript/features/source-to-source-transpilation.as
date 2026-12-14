// Transpile ActionScript 3 to JavaScript via Apache Royale:
// mxmlc -targets=JSRoyale Greeter.as
package demo {
    public class Greeter {
        public static function greet(name:String):String {
            return "Hello, " + name + "!";
        }
    }
}
