package main

import (
	"fmt"
	"math"
	"os"
	"strconv"
	"sync"
)

func clampInt(v, lo, hi int) int {
	if v < lo {
		return lo
	}
	if v > hi {
		return hi
	}
	return v
}

func isPnmSpace(b byte) bool {
	return b == ' ' || b == '\t' || b == '\n' || b == '\r'
}

func parseP6Header(buf []byte) (int, int, int, error) {
	i := 0
	tokens := make([]string, 0, 4)
	for len(tokens) < 4 && i < len(buf) {
		for i < len(buf) && isPnmSpace(buf[i]) {
			i++
		}
		if i < len(buf) && buf[i] == '#' {
			for i < len(buf) && buf[i] != '\n' {
				i++
			}
			continue
		}
		start := i
		for i < len(buf) && !isPnmSpace(buf[i]) && buf[i] != '#' {
			i++
		}
		if i > start {
			tokens = append(tokens, string(buf[start:i]))
		}
	}
	if len(tokens) < 4 || tokens[0] != "P6" {
		return 0, 0, 0, fmt.Errorf("expected P6 PPM header")
	}
	width, err1 := strconv.Atoi(tokens[1])
	height, err2 := strconv.Atoi(tokens[2])
	maxVal, err3 := strconv.Atoi(tokens[3])
	if err1 != nil || err2 != nil || err3 != nil || width <= 0 || height <= 0 || maxVal != 255 {
		return 0, 0, 0, fmt.Errorf("invalid P6 PPM dimensions or maxval")
	}
	return width, height, i + 1, nil
}

func parallelRows(height, workers int, fn func(startRow, endRow int)) {
	if workers <= 1 || height <= 1 {
		fn(0, height)
		return
	}
	if workers > height {
		workers = height
	}
	var wg sync.WaitGroup
	wg.Add(workers)
	for w := 0; w < workers; w++ {
		startRow := w * height / workers
		endRow := (w + 1) * height / workers
		go func(s, e int) {
			defer wg.Done()
			fn(s, e)
		}(startRow, endRow)
	}
	wg.Wait()
}

func main() {
	if len(os.Args) < 5 {
		fmt.Fprintln(os.Stderr, "Usage: main.go <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
		os.Exit(1)
	}

	inputPath := os.Args[1]
	outputPath := os.Args[2]
	outW, err1 := strconv.Atoi(os.Args[3])
	outH, err2 := strconv.Atoi(os.Args[4])
	if err1 != nil || err2 != nil || outW <= 0 || outH <= 0 {
		fmt.Fprintln(os.Stderr, "Invalid output dimensions")
		os.Exit(1)
	}

	workers := 1
	if len(os.Args) > 5 {
		if parsed, err := strconv.Atoi(os.Args[5]); err == nil && parsed > 0 {
			workers = parsed
		}
	}

	raw, err := os.ReadFile(inputPath)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	inW, inH, offset, err := parseP6Header(raw)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
	if len(raw) < offset+inW*inH*3 {
		fmt.Fprintln(os.Stderr, "Truncated P6 pixel payload")
		os.Exit(1)
	}

	gray := make([]float64, inW*inH)
	for i := 0; i < inW*inH; i++ {
		p := offset + i*3
		gray[i] = 0.299*float64(raw[p]) + 0.587*float64(raw[p+1]) + 0.114*float64(raw[p+2])
	}

	resized := make([]float64, outW*outH)
	parallelRows(outH, workers, func(startY, endY int) {
		for dy := startY; dy < endY; dy++ {
			sy := 0.0
			if outH > 1 {
				sy = float64(dy*(inH-1)) / float64(outH-1)
			}
			y0 := int(math.Floor(sy))
			y1 := clampInt(y0+1, 0, inH-1)
			fy := sy - float64(y0)
			row0 := y0 * inW
			row1 := y1 * inW
			dstRow := dy * outW
			for dx := 0; dx < outW; dx++ {
				sx := 0.0
				if outW > 1 {
					sx = float64(dx*(inW-1)) / float64(outW-1)
				}
				x0 := int(math.Floor(sx))
				x1 := clampInt(x0+1, 0, inW-1)
				fx := sx - float64(x0)
				resized[dstRow+dx] =
					(1.0-fx)*(1.0-fy)*gray[row0+x0] +
						fx*(1.0-fy)*gray[row0+x1] +
						(1.0-fx)*fy*gray[row1+x0] +
						fx*fy*gray[row1+x1]
			}
		}
	})

	weights := [5]float64{1, 4, 6, 4, 1}
	blurred := make([]float64, outW*outH)
	parallelRows(outH, workers, func(startY, endY int) {
		for y := startY; y < endY; y++ {
			dstRow := y * outW
			for x := 0; x < outW; x++ {
				acc := 0.0
				for ky := -2; ky <= 2; ky++ {
					sy := clampInt(y+ky, 0, outH-1) * outW
					wy := weights[ky+2]
					for kx := -2; kx <= 2; kx++ {
						sx := clampInt(x+kx, 0, outW-1)
						acc += resized[sy+sx] * wy * weights[kx+2]
					}
				}
				blurred[dstRow+x] = acc / 256.0
			}
		}
	})

	edges := make([]float64, outW*outH)
	parallelRows(outH, workers, func(startY, endY int) {
		for y := startY; y < endY; y++ {
			ym1 := clampInt(y-1, 0, outH-1) * outW
			y0 := y * outW
			yp1 := clampInt(y+1, 0, outH-1) * outW
			for x := 0; x < outW; x++ {
				xm1 := clampInt(x-1, 0, outW-1)
				xp1 := clampInt(x+1, 0, outW-1)
				gx := -blurred[ym1+xm1] + blurred[ym1+xp1] -
					2.0*blurred[y0+xm1] + 2.0*blurred[y0+xp1] -
					blurred[yp1+xm1] + blurred[yp1+xp1]
				gy := -blurred[ym1+xm1] - 2.0*blurred[ym1+x] - blurred[ym1+xp1] +
					blurred[yp1+xm1] + 2.0*blurred[yp1+x] + blurred[yp1+xp1]
				edges[y0+x] = math.Hypot(gx, gy)
			}
		}
	})

	minVal := math.Inf(1)
	maxVal := math.Inf(-1)
	for _, v := range edges {
		if v < minVal {
			minVal = v
		}
		if v > maxVal {
			maxVal = v
		}
	}

	pixelCount := outW * outH
	header := fmt.Sprintf("P5\n%d %d\n255\n", outW, outH)
	output := make([]byte, len(header)+pixelCount)
	copy(output, header)
	pixels := output[len(header):]

	span := maxVal - minVal
	minByte := 255
	maxByte := 0
	var sum int64

	for i := 0; i < pixelCount; i++ {
		val := 0
		if span >= 1e-12 {
			val = clampInt(int(math.Floor((edges[i]-minVal)*255.0/span+0.5)), 0, 255)
		}
		pixels[i] = byte(val)
		if val < minByte {
			minByte = val
		}
		if val > maxByte {
			maxByte = val
		}
		sum += int64(val)
	}

	if err := os.WriteFile(outputPath, output, 0o644); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	mean := float64(sum) / float64(pixelCount)
	fmt.Printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", outW, outH, minByte, maxByte, mean, sum)
}
