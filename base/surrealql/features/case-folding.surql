-- SurrealQL folds SQL keywords case-insensitively
LET $total_count = 0;
let $total_count = $total_count + 1;
Let $total_count = $total_count + 1;

select value $total_count;
