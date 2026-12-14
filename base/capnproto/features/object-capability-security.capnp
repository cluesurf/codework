@0xea6722b11d0ea196;

# Interface references act as unforgeable object capabilities; callees possess
# no ambient filesystem or network authority outside granted parameters.
interface FileReader {
  readAll @0 () -> (contents :Text);
}

interface LineCounter {
  countLines @0 (reader :FileReader) -> (lineCount :UInt32);
}

const grantedPathNote :Text = "/tmp/data.txt";
const expectedLines :UInt32 = 12;
