@php
  $xml = simplexml_load_string('<catalog version="1"><book id="b1"><title>Signals</title></book></catalog>');
  $bookId = (string) $xml->book['id'];
  $title = (string) $xml->book->title;
@endphp

<catalog version="1">
  <book id="{{ $bookId }}">
    <title>{{ $title }}</title>
  </book>
</catalog>
