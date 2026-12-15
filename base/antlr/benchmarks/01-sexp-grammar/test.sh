#!/bin/sh
set -eu

code_file="$1"
build_directory="$2"

mkdir -p "$build_directory"
cp "$code_file" "$build_directory/code.g4"
antlr_classpath="$build_directory"
if [ -n "${CLASSPATH:-}" ]; then
    antlr_classpath="$antlr_classpath:$CLASSPATH"
fi
for jar in \
    /usr/share/java/antlr4-runtime.jar \
    /usr/share/java/antlr4.jar \
    /usr/share/java/antlr4-tool.jar \
    /usr/share/java/antlr3-runtime.jar \
    /usr/share/java/stringtemplate4.jar \
    /usr/share/java/treelayout.jar \
    /opt/toolchains/antlr/*.jar \
    /opt/homebrew/Cellar/antlr/*/*.jar \
    /usr/local/Cellar/antlr/*/*.jar; do
    if [ -f "$jar" ]; then
        antlr_classpath="$antlr_classpath:$jar"
    fi
done

antlr4 -Xexact-output-dir -o "$build_directory" "$build_directory/code.g4"
javac -cp "$antlr_classpath" -d "$build_directory" "$build_directory"/code*.java

check_valid() {
    sample="$1"
    error_output="$(printf '%s\n' "$sample" | java -cp "$antlr_classpath" org.antlr.v4.gui.TestRig code program 2>&1 >/dev/null)"
    if [ -n "$error_output" ]; then
        printf 'expected valid parse for [%s]: %s\n' "$sample" "$error_output" >&2
        exit 1
    fi
}

check_invalid() {
    sample="$1"
    error_output="$(printf '%s\n' "$sample" | java -cp "$antlr_classpath" org.antlr.v4.gui.TestRig code program 2>&1 >/dev/null || true)"
    if [ -z "$error_output" ]; then
        printf 'expected syntax error for [%s]\n' "$sample" >&2
        exit 1
    fi
}

check_valid '42'
check_valid '-3.14'
check_valid 'letter'
check_valid '(neg 7.5)'
check_valid '(+ 1 (* 2 3))'
check_valid '(let x 10 (let y (+ x 5) (/ y 3)))'
check_valid '(call clamp (+ x 2) 0 100)'

check_invalid '()'
check_invalid '(+ 1 2'
check_invalid '(let 123 4 5)'
check_invalid '(neg 1 2)'
check_invalid '(call abs)'

printf 'status=pass grammar=antlr valid=7 invalid=5\n'
