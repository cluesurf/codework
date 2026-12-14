#!/bin/sh

compute_score() {
  score=10
  score=$((score + 15))
  score=40
  printf '%s\n' "$score"
}

compute_score
