#!/usr/bin/env tcsh
set bench_dir = `dirname "$0"`
printf '%s\n' \
  'machine	m-arm64	host-arm64	aarch64' \
  'machine	m-x64	host-x64	x86_64' \
  'assignment	c	m-arm64' \
  'assignment	rust	m-arm64' \
  'assignment	term	m-arm64' \
  'assignment	go	m-x64' \
  'edge	term	rust' \
  'edge	term	typescript' \
  'edge	rust	llvm' \
  'edge	typescript	node' \
  'edge	llvm	libc' \
  'edge	node	libc' \
  'edge	c	libc' | tcsh -f "$bench_dir/code.csh" "term"
