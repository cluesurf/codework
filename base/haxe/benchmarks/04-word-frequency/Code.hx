import haxe.io.Bytes;

class WordEntry {
    public var word:String;
    public var count:Int;

    public function new(word:String, count:Int) {
        this.word = word;
        this.count = count;
    }
}

class Code {
    public static function wordFrequency(data:Bytes, topCount:Int):String {
        var counts = new Map<String, Int>();
        var wordBuffer = Bytes.alloc(64);
        var wordLength = 0;
        var totalWords = 0;
        var dataLength = data.length;

        for (index in 0...dataLength) {
            var byte = data.get(index);
            if ((byte >= 65 && byte <= 90) || (byte >= 97 && byte <= 122)) {
                if (byte <= 90) {
                    byte += 32;
                }
                if (wordLength == wordBuffer.length) {
                    var grown = Bytes.alloc(wordBuffer.length * 2);
                    grown.blit(0, wordBuffer, 0, wordLength);
                    wordBuffer = grown;
                }
                wordBuffer.set(wordLength, byte);
                wordLength++;
            } else if (wordLength > 0) {
                var word = wordBuffer.getString(0, wordLength);
                var existing = counts.get(word);
                counts.set(word, existing == null ? 1 : existing + 1);
                totalWords++;
                wordLength = 0;
            }
        }

        if (wordLength > 0) {
            var word = wordBuffer.getString(0, wordLength);
            var existing = counts.get(word);
            counts.set(word, existing == null ? 1 : existing + 1);
            totalWords++;
        }

        var entries:Array<WordEntry> = [];
        for (word => count in counts) {
            entries.push(new WordEntry(word, count));
        }

        entries.sort(function(left:WordEntry, right:WordEntry):Int {
            if (right.count != left.count) {
                return right.count - left.count;
            }
            return left.word < right.word ? -1 : (left.word > right.word ? 1 : 0);
        });

        var output = new StringBuf();
        var limit = topCount < entries.length ? topCount : entries.length;
        for (index in 0...limit) {
            var entry = entries[index];
            output.add(entry.word);
            output.add(" ");
            output.add(entry.count);
            output.add("\n");
        }
        output.add("total ");
        output.add(totalWords);
        output.add(" unique ");
        output.add(entries.length);
        return output.toString();
    }
}
