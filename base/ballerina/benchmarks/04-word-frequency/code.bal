import ballerina/lang.array;

public type WordEntry record {|
    string word;
    int count;
|};

public function countWords(byte[] content, int topCount) returns [WordEntry[], int, int] {
    map<int> counts = {};
    byte[] current = [];
    int totalWords = 0;

    foreach byte rawByte in content {
        int value = <int>rawByte;
        if value >= 65 && value <= 90 {
            current.push(<byte>(value + 32));
        } else if value >= 97 && value <= 122 {
            current.push(rawByte);
        } else if current.length() > 0 {
            string|error wordResult = string:fromBytes(current);
            if wordResult is string {
                int existing = counts[wordResult] ?: 0;
                counts[wordResult] = existing + 1;
                totalWords += 1;
            }
            current = [];
        }
    }

    if current.length() > 0 {
        string|error wordResult = string:fromBytes(current);
        if wordResult is string {
            int existing = counts[wordResult] ?: 0;
            counts[wordResult] = existing + 1;
            totalWords += 1;
        }
    }

    WordEntry[] entries = [];
    foreach var [word, count] in counts.entries() {
        entries.push({word: word, count: count});
    }

    WordEntry[] sorted = entries.sort(array:ASCENDING, isolated function(WordEntry entry) returns [int, string] {
        return [-entry.count, entry.word];
    });

    int uniqueWords = sorted.length();
    int limit = topCount < uniqueWords ? topCount : uniqueWords;
    WordEntry[] topEntries = [];
    int index = 0;
    while index < limit {
        topEntries.push(sorted[index]);
        index += 1;
    }

    return [topEntries, totalWords, uniqueWords];
}
