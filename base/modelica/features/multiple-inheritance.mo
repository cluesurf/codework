partial class Printable
  function printLabel
    output String label = "label";
  end printLabel;
end Printable;

partial class Serializable
  function toBytes
    output Integer bytes[2] = {1, 2};
  end toBytes;
end Serializable;

class Document
  extends Printable;
  extends Serializable;
end Document;

model DocumentDemo
  Document doc;
  String label = doc.printLabel();
  Integer bytes[2] = doc.toBytes();
end DocumentDemo;
