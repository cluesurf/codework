I64 Process(Bool ok1, Bool ok2)
{
  I64 status = 0;
  if (!ok1)
    goto cleanup;
  if (!ok2)
    goto cleanup;
  status = 1;
cleanup:
  "cleanup ran (status=%d)\n", status;
  return status;
}

Process(TRUE, FALSE);
