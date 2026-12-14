MACHINE code

CONSTANTS
    VALS,
    MAX_LEN

PROPERTIES
    VALS = 0..6 &
    MAX_LEN = 4

VARIABLES
    items,
    last_items,
    last_key,
    inserted

INVARIANT
    items : seq(VALS) &
    last_items : seq(VALS) &
    last_key : VALS &
    inserted : BOOL &
    size(items) <= MAX_LEN &
    !(i).(i : 1..(size(items) - 1) => items(i) <= items(i + 1))

INITIALISATION
    items := <> ||
    last_items := <> ||
    last_key := 0 ||
    inserted := FALSE

OPERATIONS
    insert(key) =
        PRE
            key : VALS &
            size(items) < MAX_LEN
        THEN
            ANY pos WHERE
                pos : 0..size(items) &
                !(i).(i : 1..pos => items(i) <= key) &
                !(j).(j : (pos + 1)..size(items) => key <= items(j))
            THEN
                last_items := items ||
                last_key := key ||
                items := (items /|\ pos) ^ [key] ^ (items \|/ pos) ||
                inserted := TRUE
            END
        END

END
