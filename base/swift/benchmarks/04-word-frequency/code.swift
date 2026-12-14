import Foundation

struct WordCount {
    let word: String
    let count: Int
}

struct FrequencyResult {
    let entries: [WordCount]
    let totalWords: Int
    let uniqueCount: Int
}

func countWords(data: Data) -> FrequencyResult {
    var counts: [String: Int] = [:]
    var totalWords = 0
    var wordBuffer: [UInt8] = []
    wordBuffer.reserveCapacity(64)

    @inline(__always)
    func flushWord() {
        guard !wordBuffer.isEmpty else { return }
        let word = String(decoding: wordBuffer, as: UTF8.self)
        counts[word, default: 0] += 1
        totalWords += 1
        wordBuffer.removeAll(keepingCapacity: true)
    }

    data.withUnsafeBytes { rawBuffer in
        guard let base = rawBuffer.bindMemory(to: UInt8.self).baseAddress else { return }
        let count = rawBuffer.count
        for i in 0..<count {
            let byte = base[i]
            if byte >= 65 && byte <= 90 {
                wordBuffer.append(byte &+ 32)
            } else if byte >= 97 && byte <= 122 {
                wordBuffer.append(byte)
            } else {
                flushWord()
            }
        }
        flushWord()
    }

    let sorted = counts.sorted { a, b in
        if a.value != b.value {
            return a.value > b.value
        }
        return a.key.utf8.lexicographicallyPrecedes(b.key.utf8)
    }.map { WordCount(word: $0.key, count: $0.value) }

    return FrequencyResult(entries: sorted, totalWords: totalWords, uniqueCount: counts.count)
}
