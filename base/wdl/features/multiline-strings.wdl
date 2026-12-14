version 1.1

task two_line_address {
  command <<<
    cat <<'EOF'
Line 1
Line 2
EOF
  >>>

  output {
    String address = read_string(stdout())
  }
}
