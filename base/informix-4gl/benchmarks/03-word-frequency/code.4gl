# ASCII word frequency counter in Informix-4GL with open-addressed hash table
DEFINE g_slots ARRAY[131072] OF INTEGER
DEFINE g_words ARRAY[65536] OF VARCHAR(128)
DEFINE g_counts ARRAY[65536] OF INTEGER
DEFINE g_order ARRAY[65536] OF INTEGER
DEFINE g_total DECIMAL(18, 0)
DEFINE g_unique INTEGER

FUNCTION wf_hash(w)
    DEFINE w VARCHAR(128)
    DEFINE h DECIMAL(18, 0)
    DEFINE i, len_w, code INTEGER
    LET h = 5381
    LET len_w = LENGTH(w)
    FOR i = 1 TO len_w
        LET code = ASCII(w[i, i])
        LET h = (h * 33 + code) MOD 2147483647
    END FOR
    RETURN (h MOD 131072) + 1
END FUNCTION

FUNCTION wf_record(w)
    DEFINE w VARCHAR(128)
    DEFINE idx, slot, placed INTEGER
    LET g_total = g_total + 1
    LET idx = wf_hash(w)
    LET placed = 0
    WHILE placed = 0
        LET slot = g_slots[idx]
        IF slot = 0 THEN
            LET g_unique = g_unique + 1
            LET g_words[g_unique] = w
            LET g_counts[g_unique] = 1
            LET g_slots[idx] = g_unique
            LET placed = 1
        ELSE
            IF g_words[slot] = w THEN
                LET g_counts[slot] = g_counts[slot] + 1
                LET placed = 1
            ELSE
                LET idx = idx + 1
                IF idx > 131072 THEN
                    LET idx = 1
                END IF
            END IF
        END IF
    END WHILE
END FUNCTION

FUNCTION count_words_file(input_path, top_n)
    DEFINE input_path VARCHAR(512)
    DEFINE top_n INTEGER
    DEFINE line_buf VARCHAR(4096)
    DEFINE cur VARCHAR(128)
    DEFINE ch CHAR(1)
    DEFINE code, i, j, gap, v, a, b, swap_flag, done_flag, lim, ent INTEGER
    DEFINE cnt_s, tot_s, uniq_s VARCHAR(32)

    LET g_total = 0
    LET g_unique = 0
    FOR i = 1 TO 131072
        LET g_slots[i] = 0
    END FOR

    CALL channel::open_file("in", input_path, "r")
    WHILE channel::read("in", [line_buf])
        LET cur = ""
        FOR i = 1 TO LENGTH(line_buf)
            LET ch = line_buf[i, i]
            LET code = ASCII(ch)
            IF code >= 65 AND code <= 90 THEN
                LET cur = cur CLIPPED, ASCII(code + 32)
            ELSE
                IF code >= 97 AND code <= 122 THEN
                    LET cur = cur CLIPPED, ch
                ELSE
                    IF LENGTH(cur) > 0 THEN
                        CALL wf_record(cur)
                        LET cur = ""
                    END IF
                END IF
            END IF
        END FOR
        IF LENGTH(cur) > 0 THEN
            CALL wf_record(cur)
        END IF
    END WHILE
    CALL channel::close("in")

    IF g_unique > 0 THEN
        FOR i = 1 TO g_unique
            LET g_order[i] = i
        END FOR
        LET gap = g_unique / 2
        WHILE gap >= 1
            FOR i = gap + 1 TO g_unique
                LET v = g_order[i]
                LET j = i
                LET done_flag = 0
                WHILE j > gap AND done_flag = 0
                    LET a = g_order[j - gap]
                    LET b = v
                    LET swap_flag = 0
                    IF g_counts[a] < g_counts[b] THEN
                        LET swap_flag = 1
                    ELSE
                        IF g_counts[a] = g_counts[b] AND g_words[a] > g_words[b] THEN
                            LET swap_flag = 1
                        END IF
                    END IF
                    IF swap_flag = 1 THEN
                        LET g_order[j] = g_order[j - gap]
                        LET j = j - gap
                    ELSE
                        LET done_flag = 1
                    END IF
                END WHILE
                LET g_order[j] = v
            END FOR
            LET gap = gap / 2
        END WHILE

        LET lim = top_n
        IF g_unique < lim THEN
            LET lim = g_unique
        END IF
        FOR i = 1 TO lim
            LET ent = g_order[i]
            LET cnt_s = g_counts[ent] USING "<<<<<<<<<&"
            DISPLAY g_words[ent] CLIPPED, " ", cnt_s CLIPPED
        END FOR
    END IF

    LET tot_s = g_total USING "<<<<<<<<<<<<<<<<<&"
    LET uniq_s = g_unique USING "<<<<<<<<<&"
    DISPLAY "total ", tot_s CLIPPED, " unique ", uniq_s CLIPPED
END FUNCTION
