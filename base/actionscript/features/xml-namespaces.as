package demo {
    public class XmlDemo {
        public static function main():void {
            var book:Namespace = new Namespace("book", "http://example.com/book");
            var ui:Namespace = new Namespace("ui", "http://example.com/ui");
            var doc:XML = <doc xmlns:book="http://example.com/book" xmlns:ui="http://example.com/ui">
                <book:title>Dune</book:title>
                <ui:title>Reader</ui:title>
            </doc>;
            trace(doc.book::title, doc.ui::title); // Dune Reader
        }
    }
}
