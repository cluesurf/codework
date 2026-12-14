MACHINE test

INCLUDES code

ASSERTIONS
    !(i).(i : 1..(size(items) - 1) => items(i) <= items(i + 1));
    inserted = TRUE => size(items) = size(last_items) + 1;
    inserted = TRUE =>
        !(v).(v : VALS =>
            card({i | i : 1..size(items) & items(i) = v}) =
            card({j | j : 1..size(last_items) & last_items(j) = v}) +
            bool(v = last_key) - 0)

OPERATIONS
    run_insert(key) =
        PRE
            key : VALS &
            size(items) < MAX_LEN
        THEN
            insert(key)
        END

END
