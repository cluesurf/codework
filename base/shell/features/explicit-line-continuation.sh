#!/bin/sh

compute_continued_total() {
  total=$((10 \
    + 20 \
    + 30))
  printf '%s\n' "$total"
}

compute_continued_total
