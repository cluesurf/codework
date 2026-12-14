# Run with: printf "INFO ok\nERROR disk\nWARN slow\nERROR net\n" | awk -f record-pattern-actions.awk
/^ERROR/ {
  errorCount++
}

/^WARN/ {
  warnings[++warningCount] = $2
}

END {
  print "errorCount=" (errorCount + 0)
  for (i = 1; i <= warningCount; i++) {
    print "warning=" warnings[i]
  }
}
