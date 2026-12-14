package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

func main() {
	if len(os.Args) < 4 {
		fmt.Fprintln(os.Stderr, "Usage: test.go <base_url> <jobs_file> <concurrency>")
		os.Exit(1)
	}

	baseURL := strings.TrimRight(os.Args[1], "/")
	jobsPath := os.Args[2]
	concurrency, err := strconv.Atoi(os.Args[3])
	if err != nil || concurrency < 1 {
		concurrency = 1
	}

	data, err := os.ReadFile(jobsPath)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	var jobs []jobInput
	for _, raw := range strings.Split(string(data), "\n") {
		line := strings.TrimSpace(raw)
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		fields := strings.Fields(line)
		if len(fields) < 2 {
			continue
		}
		timeoutMs, err := strconv.Atoi(fields[1])
		if err != nil {
			continue
		}
		jobs = append(jobs, jobInput{id: fields[0], timeoutMs: timeoutMs})
	}

	results := runJobs(baseURL, jobs, concurrency)

	writer := bufio.NewWriter(os.Stdout)
	var completed, failed int
	var checksum int64

	for _, res := range results {
		switch res.status {
		case "ok":
			completed++
			checksum += res.detail
			fmt.Fprintf(writer, "%s ok %d\n", res.id, res.detail)
		case "http_error":
			failed++
			fmt.Fprintf(writer, "%s http_error %d\n", res.id, res.detail)
		default:
			failed++
			fmt.Fprintf(writer, "%s timeout\n", res.id)
		}
	}

	fmt.Fprintf(writer, "completed %d failed %d checksum %d\n", completed, failed, checksum)
	writer.Flush()
}
