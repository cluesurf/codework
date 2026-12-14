import ballerina/io;

xmlns "http://example.com/book" as book;
xmlns "http://example.com/ui" as ui;

public function main() {
    xml doc = xml `<root xmlns:book="http://example.com/book" xmlns:ui="http://example.com/ui">
        <book:title>Signals</book:title>
        <ui:title>Catalog</ui:title>
    </root>`;
    io:println((doc/<book:title>).data());
    io:println((doc/<ui:title>).data());
}
