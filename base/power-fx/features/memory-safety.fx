// Power Fx enforces memory safety with zero raw pointers or manual frees
NumberList := Type( [ { Value: Number } ] );
UpdateSummary := Type( { sum: Number, length: Number } );

sumValues(items: NumberList): Number =
    Sum(items, Value);

runSafeUpdate(): UpdateSummary = {
    ClearCollect(numbers, [2, 4, 6]);
    Set(initialSum, sumValues(numbers)); // 12
    Collect(numbers, { Value: 8 });
    { sum: initialSum, length: CountRows(numbers) } // { sum: 12, length: 4 }
};
