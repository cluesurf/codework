import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Main {
    public static void main(String[] args) throws Exception {
        if (args.length < 2) {
            System.err.println("Usage: java Main <input_file> <top_n>");
            System.exit(1);
        }

        byte[] data = Files.readAllBytes(Path.of(args[0]));
        int topN = Integer.parseInt(args[1]);

        Map<String, Integer> counts = new HashMap<>();
        byte[] wordBuf = new byte[64];
        int wordLen = 0;
        long total = 0L;

        for (byte raw : data) {
            int b = raw & 0xFF;
            if ((b >= 65 && b <= 90) || (b >= 97 && b <= 122)) {
                if (b <= 90) {
                    b += 32;
                }
                if (wordLen == wordBuf.length) {
                    byte[] next = new byte[wordBuf.length * 2];
                    System.arraycopy(wordBuf, 0, next, 0, wordLen);
                    wordBuf = next;
                }
                wordBuf[wordLen++] = (byte) b;
            } else if (wordLen > 0) {
                String word = new String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII);
                counts.merge(word, 1, Integer::sum);
                total++;
                wordLen = 0;
            }
        }
        if (wordLen > 0) {
            String word = new String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII);
            counts.merge(word, 1, Integer::sum);
            total++;
        }

        List<Map.Entry<String, Integer>> entries = new ArrayList<>(counts.entrySet());
        entries.sort((a, b) -> {
            int cmp = Integer.compare(b.getValue(), a.getValue());
            return cmp != 0 ? cmp : a.getKey().compareTo(b.getKey());
        });

        StringBuilder sb = new StringBuilder();
        int limit = Math.min(topN, entries.size());
        for (int i = 0; i < limit; i++) {
            Map.Entry<String, Integer> e = entries.get(i);
            sb.append(e.getKey()).append(' ').append(e.getValue()).append('\n');
        }
        sb.append("total ").append(total).append(" unique ").append(counts.size());
        System.out.println(sb.toString());
    }
}
