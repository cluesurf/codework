using System.Text;

static class Code
{
    public static string WordFrequency(byte[] data, int topN)
    {
        var counts = new Dictionary<string, int>(StringComparer.Ordinal);
        byte[] wordBuf = new byte[64];
        int wordLen = 0;
        long total = 0;

        for (int i = 0; i < data.Length; i++)
        {
            byte b = data[i];
            if ((b >= 65 && b <= 90) || (b >= 97 && b <= 122))
            {
                if (b <= 90) b = (byte)(b + 32);
                if (wordLen == wordBuf.Length)
                {
                    Array.Resize(ref wordBuf, wordBuf.Length * 2);
                }
                wordBuf[wordLen++] = b;
            }
            else if (wordLen > 0)
            {
                string word = Encoding.ASCII.GetString(wordBuf, 0, wordLen);
                counts.TryGetValue(word, out int c);
                counts[word] = c + 1;
                total++;
                wordLen = 0;
            }
        }

        if (wordLen > 0)
        {
            string word = Encoding.ASCII.GetString(wordBuf, 0, wordLen);
            counts.TryGetValue(word, out int c);
            counts[word] = c + 1;
            total++;
        }

        var entries = new List<KeyValuePair<string, int>>(counts);
        entries.Sort((a, b) =>
        {
            int cmp = b.Value.CompareTo(a.Value);
            return cmp != 0 ? cmp : string.CompareOrdinal(a.Key, b.Key);
        });

        var sb = new StringBuilder();
        int limit = Math.Min(topN, entries.Count);
        for (int i = 0; i < limit; i++)
        {
            sb.Append(entries[i].Key).Append(' ').Append(entries[i].Value).Append('\n');
        }
        sb.Append("total ").Append(total).Append(" unique ").Append(counts.Count);
        return sb.ToString();
    }
}
