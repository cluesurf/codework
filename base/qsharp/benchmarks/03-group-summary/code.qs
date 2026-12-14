namespace Code {
    import Std.Math.Sqrt;
    import Std.Convert.IntAsDouble;

    function SortDoubles(values : Double[]) : Double[] {
        mutable sorted = values;
        let count = Length(sorted);
        for index in 1..count - 1 {
            let key = sorted[index];
            mutable position = index - 1;
            while position >= 0 and sorted[position] > key {
                set sorted w/= position + 1 <- sorted[position];
                set position -= 1;
            }
            set sorted w/= position + 1 <- key;
        }
        return sorted;
    }

    function SummarizeGroup(categories : String[], values : Double[], target : String) : (Int, Double, Double, Double) {
        mutable selected : Double[] = [];
        for index in 0..Length(categories) - 1 {
            if categories[index] == target {
                set selected += [values[index]];
            }
        }

        let count = Length(selected);
        if count == 0 {
            return (0, 0.0, 0.0, 0.0);
        }

        let sorted = SortDoubles(selected);
        mutable total = 0.0;
        for value in sorted {
            set total += value;
        }
        let mean = total / IntAsDouble(count);

        let middle = count / 2;
        let median = if count % 2 == 1 {
            sorted[middle]
        } else {
            (sorted[middle - 1] + sorted[middle]) / 2.0
        };

        mutable varianceSum = 0.0;
        for value in sorted {
            let delta = value - mean;
            set varianceSum += delta * delta;
        }
        let standardDeviation = Sqrt(varianceSum / IntAsDouble(count));
        return (count, mean, median, standardDeviation);
    }
}
