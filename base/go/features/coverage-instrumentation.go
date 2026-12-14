package main

import "testing"

// Run with coverage: go test -coverprofile=coverage.out ./...
func classify(n int) string {
	if n >= 0 {
		return "positive"
	}
	return "negative"
}

func TestClassifyPositive(t *testing.T) {
	if classify(5) != "positive" {
		t.Fatal("expected positive")
	}
}
