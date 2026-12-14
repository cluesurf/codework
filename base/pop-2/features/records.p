comment Define a Book record class with named selector functions;
vars consbook destbook isbook title pages b summary;
recordfns("book", [0 0]) -> destbook -> consbook -> isbook -> pages -> title;
consbook('SICP', 657) -> b;
title(b) >< ' (' >< pages(b) >< ' pages)' -> summary;
summary =>
