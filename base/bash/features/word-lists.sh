#!/usr/bin/env bash

seasons=(spring summer autumn winter)

printf 'count=%d\n' "${#seasons[@]}"
printf '%s\n' "${seasons[@]}"
