process(ok1, ok2) {
  extrn printf;
  auto status;
  status = 0;
  if (!ok1)
    goto cleanup;
  if (!ok2)
    goto cleanup;
  status = 1;
cleanup:
  printf("cleanup status=%d*n", status);
  return(status);
}

main() {
  process(1, 0);
}
