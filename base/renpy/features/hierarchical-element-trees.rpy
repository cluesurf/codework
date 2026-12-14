init python:
    import xml.etree.ElementTree as ET
    doc = ET.fromstring(
        '<catalog version="1"><book id="b1"><title>Signals</title></book></catalog>'
    )
    book = doc.find("book")
    book_id = book.attrib["id"]
    book_title = book.find("title").text

label start:
    "Book [book_id]: [book_title]"
    return
