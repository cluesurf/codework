#!/usr/bin/env bash

seasons=(spring summer autumn winter)

printf 'count: %s\n' "${#seasons[@]}"
printf '%s\n' "${seasons[@]}"
