@0xfd5accb336da7392;

interface Printable {
  printLabel @0 () -> (label :Text);
}

interface Serializable {
  toBytes @0 () -> (bytes :Data);
}

interface Document extends(Printable, Serializable) {
  title @0 () -> (name :Text);
}

const expectedLabel :Text = "label";
const expectedBytes :Data = 0x"01 02";
