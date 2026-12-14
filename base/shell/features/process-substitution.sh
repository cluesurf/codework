#!/usr/bin/env bash

diff <(printf 'a\nb\n') <(printf 'a\nc\n') || true
