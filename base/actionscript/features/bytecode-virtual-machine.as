// Compile to AVM2 ABC bytecode (.swf) with mxmlc and run on Flash Player / AIR:
// mxmlc Hello.as -output Hello.swf
package {
    import flash.display.Sprite;

    public class Hello extends Sprite {
        public function Hello() {
            trace("Hello, Ada!");
        }
    }
}
