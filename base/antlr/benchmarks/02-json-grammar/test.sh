#!/bin/sh
set -eu

code_file="$1"
build_directory="$2"

mkdir -p "$build_directory"
antlr4 -o "$build_directory" "$code_file"
javac -d "$build_directory" "$build_directory"/code*.java

check_valid() {
    sample="$1"
    error_output="$(printf '%s\n' "$sample" | java -cp "$build_directory:${CLASSPATH:-}" org.antlr.v4.gui.TestRig code json 2>&1 >/dev/null)"
    if [ -n "$error_output" ]; then
        printf 'expected valid parse for [%s]: %s\n' "$sample" "$error_output" >&2
        exit 1
    fi
}

check_invalid() {
    sample="$1"
    error_output="$(printf '%s\n' "$sample" | java -cp "$build_directory:${CLASSPATH:-}" org.antlr.v4.gui.TestRig code json 2>&1 >/dev/null || true)"
    if [ -z "$error_output" ]; then
        printf 'expected syntax error for [%s]\n' "$sample" >&2
        exit 1
    fi
}

check_valid '{}'
check_valid '[]'
check_valid '"hello\n\u0041"'
check_valid '{"language":"rust","version":1,"passed":true,"error":null,"timings":[12.5,-0.25e+2,0]}'

check_invalid '{"a": 1,}'
check_invalid '{a: 1}'
check_invalid '[01]'
check_invalid '"\x41"'
check_invalid '[1, 2'

printf 'status=pass grammar=antlr valid=4 invalid=5\n'
