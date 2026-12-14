package main

import (
	"context"
	"io"
	"net/http"
	"net/url"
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

func runJobs(baseURL string, jobs []jobInput, concurrency int) []jobResult {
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

	return results
}
