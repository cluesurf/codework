xquery version "3.1";

declare namespace book = "http://example.com/book";
declare namespace ui = "http://example.com/ui";

let $document :=
  <view xmlns:book="http://example.com/book" xmlns:ui="http://example.com/ui">
    <book:title>Signals</book:title>
    <ui:title>Catalog</ui:title>
  </view>
return map {
  "book-title": string($document/book:title),
  "ui-title": string($document/ui:title)
}
