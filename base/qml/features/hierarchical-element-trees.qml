import QtQuick

Item {
    id: catalog
    property int version: 1

    Item {
        id: book
        property string bookId: "b1"

        Text {
            id: bookTitle
            text: "Signals"
        }
    }

    Component.onCompleted: {
        console.log(book.bookId, bookTitle.text)
    }
}
