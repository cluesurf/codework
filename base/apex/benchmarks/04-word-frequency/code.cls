// Word frequency counter in Salesforce Apex
public with sharing class CodeworkWordFrequency {
    public class WordEntry implements Comparable {
        public String word;
        public Integer count;

        public WordEntry(String word, Integer count) {
            this.word = word;
            this.count = count;
        }

        public Integer compareTo(Object otherObject) {
            WordEntry other = (WordEntry) otherObject;
            if (this.count != other.count) {
                return other.count - this.count;
            }
            return this.word.compareTo(other.word);
        }
    }

    public static List<String> countWords(String content, Integer topN) {
        Map<String, Integer> counts = new Map<String, Integer>();
        Integer totalWords = 0;
        List<Integer> currentCodes = new List<Integer>();
        Integer length = content == null ? 0 : content.length();

        for (Integer i = 0; i <= length; i++) {
            Integer code = i < length ? content.charAt(i) : 0;
            if (code >= 65 && code <= 90) {
                currentCodes.add(code + 32);
            } else if (code >= 97 && code <= 122) {
                currentCodes.add(code);
            } else if (!currentCodes.isEmpty()) {
                String word = String.fromCharArray(currentCodes);
                Integer prev = counts.get(word);
                counts.put(word, prev == null ? 1 : prev + 1);
                totalWords++;
                currentCodes.clear();
            }
        }

        List<WordEntry> entries = new List<WordEntry>();
        for (String key : counts.keySet()) {
            entries.add(new WordEntry(key, counts.get(key)));
        }
        entries.sort();

        List<String> lines = new List<String>();
        Integer limitCount = Math.min(Math.max(0, topN), entries.size());
        for (Integer i = 0; i < limitCount; i++) {
            lines.add(entries[i].word + ' ' + entries[i].count);
        }
        lines.add('total ' + totalWords + ' unique ' + entries.size());
        return lines;
    }
}
