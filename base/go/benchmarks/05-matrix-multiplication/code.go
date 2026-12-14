package main

type matrixSummary struct {
	size    int
	trace   float64
	sum     float64
	corners [3]float64
}

func multiplyMatrices(size int, left, right []float64) matrixSummary {
	count := size * size
	product := make([]float64, count)

	for row := 0; row < size; row++ {
		rowOffset := row * size
		cRow := product[rowOffset : rowOffset+size]
		for inner := 0; inner < size; inner++ {
			scale := left[rowOffset+inner]
			bRow := right[inner*size : inner*size+size]
			for col := 0; col < size; col++ {
				cRow[col] += scale * bRow[col]
			}
		}
	}

	trace := 0.0
	for i := 0; i < size; i++ {
		trace += product[i*size+i]
	}

	sum := 0.0
	for _, v := range product {
		sum += v
	}

	mid := size / 2
	return matrixSummary{
		size:    size,
		trace:   trace,
		sum:     sum,
		corners: [3]float64{product[0], product[mid*size+mid], product[count-1]},
	}
}
