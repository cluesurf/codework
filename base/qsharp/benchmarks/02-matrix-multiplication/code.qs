namespace Code {
    function MultiplyMatrices(size : Int, left : Double[], right : Double[]) : (Double, Double, Double, Double, Double) {
        mutable product = [0.0, size = size * size];
        for row in 0..size - 1 {
            for inner in 0..size - 1 {
                let leftValue = left[row * size + inner];
                for column in 0..size - 1 {
                    let index = row * size + column;
                    set product w/= index <- product[index] + leftValue * right[inner * size + column];
                }
            }
        }

        mutable trace = 0.0;
        mutable total = 0.0;
        for row in 0..size - 1 {
            set trace += product[row * size + row];
            for column in 0..size - 1 {
                set total += product[row * size + column];
            }
        }
        let middle = size / 2;
        return (
            trace,
            total,
            product[0],
            product[middle * size + middle],
            product[size * size - 1]
        );
    }
}
