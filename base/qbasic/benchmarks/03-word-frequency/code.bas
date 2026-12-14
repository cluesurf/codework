FUNCTION HashWord& (w AS STRING, cap AS LONG)
    DIM h AS _INTEGER64
    DIM i AS LONG
    h = 5381
    FOR i = 1 TO LEN(w)
        h = (h * 33 + ASC(w, i)) MOD 2147483647
    NEXT i
    HashWord& = h MOD cap
END FUNCTION

FUNCTION EntryLess% (a AS LONG, b AS LONG, words() AS STRING, counts() AS LONG)
    IF counts(a) <> counts(b) THEN
        IF counts(a) > counts(b) THEN EntryLess% = -1 ELSE EntryLess% = 0
        EXIT FUNCTION
    END IF
    IF words(a) < words(b) THEN EntryLess% = -1 ELSE EntryLess% = 0
END FUNCTION

SUB MergeSortEntries (lo AS LONG, hi AS LONG, order() AS LONG, scratch() AS LONG, words() AS STRING, counts() AS LONG)
    IF lo >= hi THEN EXIT SUB
    DIM midPoint AS LONG
    DIM leftIdx AS LONG
    DIM rightIdx AS LONG
    DIM dst AS LONG
    DIM i AS LONG

    midPoint = (lo + hi) \ 2
    CALL MergeSortEntries(lo, midPoint, order(), scratch(), words(), counts())
    CALL MergeSortEntries(midPoint + 1, hi, order(), scratch(), words(), counts())

    leftIdx = lo
    rightIdx = midPoint + 1
    dst = lo
    DO WHILE leftIdx <= midPoint AND rightIdx <= hi
        IF EntryLess%(order(leftIdx), order(rightIdx), words(), counts()) THEN
            scratch(dst) = order(leftIdx)
            leftIdx = leftIdx + 1
        ELSE
            scratch(dst) = order(rightIdx)
            rightIdx = rightIdx + 1
        END IF
        dst = dst + 1
    LOOP
    DO WHILE leftIdx <= midPoint
        scratch(dst) = order(leftIdx)
        leftIdx = leftIdx + 1
        dst = dst + 1
    LOOP
    DO WHILE rightIdx <= hi
        scratch(dst) = order(rightIdx)
        rightIdx = rightIdx + 1
        dst = dst + 1
    LOOP
    FOR i = lo TO hi
        order(i) = scratch(i)
    NEXT i
END SUB

SUB CountWordFrequencies (content AS STRING, topN AS LONG, outWords() AS STRING, outCounts() AS LONG, outLen AS LONG, totalWords AS _INTEGER64, uniqueWords AS LONG)
    totalWords = 0
    uniqueWords = 0
    outLen = 0
    IF LEN(content) = 0 THEN EXIT SUB

    DIM tableCap AS LONG
    DIM entryCap AS LONG
    tableCap = 131072
    entryCap = 65536

    REDIM slots(0 TO tableCap - 1) AS LONG
    REDIM words(1 TO entryCap) AS STRING
    REDIM counts(1 TO entryCap) AS LONG

    DIM current AS STRING
    DIM i AS LONG
    DIM ch AS INTEGER
    DIM idx AS LONG
    DIM slot AS LONG
    DIM placed AS INTEGER

    current = ""
    FOR i = 1 TO LEN(content)
        ch = ASC(content, i)
        IF ch >= 65 AND ch <= 90 THEN
            current = current + CHR$(ch + 32)
        ELSEIF ch >= 97 AND ch <= 122 THEN
            current = current + CHR$(ch)
        ELSEIF LEN(current) > 0 THEN
            totalWords = totalWords + 1
            idx = HashWord&(current, tableCap)
            placed = 0
            DO WHILE placed = 0
                slot = slots(idx)
                IF slot = 0 THEN
                    uniqueWords = uniqueWords + 1
                    words(uniqueWords) = current
                    counts(uniqueWords) = 1
                    slots(idx) = uniqueWords
                    placed = 1
                ELSEIF words(slot) = current THEN
                    counts(slot) = counts(slot) + 1
                    placed = 1
                ELSE
                    idx = idx + 1
                    IF idx >= tableCap THEN idx = 0
                END IF
            LOOP
            current = ""
        END IF
    NEXT i

    IF LEN(current) > 0 THEN
        totalWords = totalWords + 1
        idx = HashWord&(current, tableCap)
        placed = 0
        DO WHILE placed = 0
            slot = slots(idx)
            IF slot = 0 THEN
                uniqueWords = uniqueWords + 1
                words(uniqueWords) = current
                counts(uniqueWords) = 1
                slots(idx) = uniqueWords
                placed = 1
            ELSEIF words(slot) = current THEN
                counts(slot) = counts(slot) + 1
                placed = 1
            ELSE
                idx = idx + 1
                IF idx >= tableCap THEN idx = 0
            END IF
        LOOP
    END IF

    IF uniqueWords = 0 THEN EXIT SUB

    REDIM order(1 TO uniqueWords) AS LONG
    REDIM scratch(1 TO uniqueWords) AS LONG
    FOR i = 1 TO uniqueWords
        order(i) = i
    NEXT i
    IF uniqueWords > 1 THEN
        CALL MergeSortEntries(1, uniqueWords, order(), scratch(), words(), counts())
    END IF

    outLen = topN
    IF uniqueWords < outLen THEN outLen = uniqueWords
    IF outLen > 0 THEN
        REDIM outWords(1 TO outLen) AS STRING
        REDIM outCounts(1 TO outLen) AS LONG
        FOR i = 1 TO outLen
            outWords(i) = words(order(i))
            outCounts(i) = counts(order(i))
        NEXT i
    END IF
END SUB
