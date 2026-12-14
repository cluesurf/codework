import ballerina/io;

type BookInfo record {|
    string id;
    string title;
|};

function queryBook() returns BookInfo|error {
    xml catalog = xml `<catalog version="1"><book id="b1"><title>Signals</title></book></catalog>`;
    xml book = catalog/<book>;
    string id = check book.id;
    string title = (book/<title>).data();
    return {id: id, title: title};
}

public function main() returns error? {
    io:println(check queryBook());
}
