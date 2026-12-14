% finally runs cleanup on both normal returns and thrown exceptions
define run_with_cleanup(should_fail, log)
{
   try
   {
      list_append(log, "open");
      if (should_fail)
      {
         throw RunTimeError, "forced failure";
      }
   }
   finally
   {
      list_append(log, "closed");
   }
}

variable ok_log = {};
run_with_cleanup(0, ok_log);
vmessage("normal = %s, %s", ok_log[0], ok_log[1]);

variable err_log = {};
try { run_with_cleanup(1, err_log); } catch RunTimeError: { }
vmessage("failed = %s, %s", err_log[0], err_log[1]);
