# Run with: printf "Ada 100\nBen 250\nCam 150\n" | awk -f automatic-record-cycle.awk
{
  detailCount++
  grandTotal += $2
}

END {
  print detailCount, grandTotal
}
