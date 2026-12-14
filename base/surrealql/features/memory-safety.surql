-- SurrealQL evaluates immutable value slices and transactional mutations safely without GC pauses
BEGIN TRANSACTION;
LET $values = [10, 20, 30, 40, 50];
LET $slice_sum = math::sum($values[1..4]);
LET $updated = array::push($values, 60);
COMMIT TRANSACTION;

RETURN { slice_sum: $slice_sum, count: array::len($updated) };
