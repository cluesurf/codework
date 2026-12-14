/* Host C embedding via the ooREXX native API (<oorexxapi.h>):
 *   RexxInstance *instance;
 *   RexxThreadContext *context;
 *   RexxCreateInterpreter(&instance, &context, NULL);
 *   RexxObjectPtr result = context->Interpret("return 6 * 7");
 *   wholenumber_t answer = 0;
 *   context->ObjectToWholeNumber(result, &answer);  // 42
 *   instance->Terminate();
 */
say host_run_script("return 6 * 7")
exit 0

host_run_script: procedure
  parse arg snippet
  interpret snippet
