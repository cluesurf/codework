import groovy.transform.CompileStatic
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths

@CompileStatic
class WordEntry {
    final String word
    final int count

    WordEntry(String word, int count) {
        this.word = word
        this.count = count
    }
}

@CompileStatic
void runWordFrequency(String filePath, int topN) {
    byte[] raw = Files.readAllBytes(Paths.get(filePath))
    Map<String, int[]> counts = new HashMap<>()
    byte[] wordBuf = new byte[Math.max(64, Math.min(raw.length, 4096))]
    int wordLen = 0
    int totalWords = 0

    for (int i = 0; i < raw.length; i++) {
        int b = raw[i] & 0xFF
        if (b >= 65 && b <= 90) {
            b += 32
        }
        if (b >= 97 && b <= 122) {
            if (wordLen == wordBuf.length) {
                wordBuf = Arrays.copyOf(wordBuf, wordBuf.length * 2)
            }
            wordBuf[wordLen++] = (byte) b
        } else if (wordLen > 0) {
            String word = new String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII)
            int[] holder = counts.get(word)
            if (holder == null) {
                counts.put(word, [1] as int[])
            } else {
                holder[0]++
            }
            totalWords++
            wordLen = 0
        }
    }

    if (wordLen > 0) {
        String word = new String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII)
        int[] holder = counts.get(word)
        if (holder == null) {
            counts.put(word, [1] as int[])
        } else {
            holder[0]++
        }
        totalWords++
    }

    List<WordEntry> entries = new ArrayList<>(counts.size())
    for (Map.Entry<String, int[]> entry : counts.entrySet()) {
        entries.add(new WordEntry(entry.key, entry.value[0]))
    }

    entries.sort({ WordEntry a, WordEntry b ->
        int cmp = Integer.compare(b.count, a.count)
        return cmp != 0 ? cmp : a.word.compareTo(b.word)
    } as Comparator<WordEntry>)

    StringBuilder sb = new StringBuilder()
    int outCount = Math.min(topN, entries.size())
    for (int i = 0; i < outCount; i++) {
        WordEntry e = entries.get(i)
        sb.append(e.word).append(' ').append(e.count).append('\n')
    }
    sb.append('total ').append(totalWords).append(' unique ').append(counts.size()).append('\n')
    print sb.toString()
}

if (args.length < 1) {
    System.err.println "Usage: main.groovy <input_file> [top_n]"
    System.exit(1)
}

String filePath = args[0]
int topN = args.length > 1 ? Math.max(0, Integer.parseInt(args[1])) : 10
runWordFrequency(filePath, topN)
