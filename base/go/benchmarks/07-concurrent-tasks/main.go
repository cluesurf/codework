package main

import (
	"bufio"
	"context"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"os"
	"sort"
	"strconv"
	"strings"
	"sync"
	"time"
)

type jobInput struct {
	id        string
	timeoutMs int
}

type jobResult struct {
	id     string
	status string
	detail int64
}

func runJob(client *http.Client, baseURL string, job jobInput) jobResult {
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(job.timeoutMs)*time.Millisecond)
	defer cancel()

	endpoint := baseURL + "/job/" + url.PathEscape(job.id)
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, endpoint, nil)
	if err != nil {
		return jobResult{id: job.id, status: "timeout"}
	}

	resp, err := client.Do(req)
	if err != nil {
		return jobResult{id: job.id, status: "timeout"}
	}
	defer resp.Body.Close()

	body, err := io.ReadAll(resp.Body)
	if err != nil {
		return jobResult{id: job.id, status: "timeout"}
	}

	if resp.StatusCode != http.StatusOK {
		return jobResult{id: job.id, status: "http_error", detail: int64(resp.StatusCode)}
	}

	val, err := strconv.ParseInt(strings.TrimSpace(string(body)), 10, 64)
	if err != nil {
		return jobResult{id: job.id, status: "http_error", detail: int64(resp.StatusCode)}
	}

	return jobResult{id: job.id, status: "ok", detail: val}
}

func main() {
	if len(os.Args) < 4 {
		fmt.Fprintln(os.Stderr, "Usage: main.go <base_url> <jobs_file> <concurrency>")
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

	transport := &http.Transport{
		MaxIdleConnsPerHost: concurrency,
		MaxConnsPerHost:     concurrency,
	}
	client := &http.Client{Transport: transport}

	results := make([]jobResult, len(jobs))
	work := make(chan int, len(jobs))
	for i := range jobs {
		work <- i
	}
	close(work)

	workerCount := concurrency
	if workerCount > len(jobs) && len(jobs) > 0 {
		workerCount = len(jobs)
	}
	if len(jobs) == 0 {
		workerCount = 0
	}

	var wg sync.WaitGroup
	wg.Add(workerCount)
	for w := 0; w < workerCount; w++ {
		go func() {
			defer wg.Done()
			for idx := range work {
				results[idx] = runJob(client, baseURL, jobs[idx])
			}
		}()
	}
	wg.Wait()

	sort.Slice(results, func(i, j int) bool {
		return results[i].id < results[j].id
	})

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
