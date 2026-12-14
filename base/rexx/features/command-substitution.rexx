/* REXX captures subcommand output via ADDRESS WITH OUTPUT STEM */
greeting = capture("echo hello") || " world"
say greeting
exit 0

capture: procedure
  parse arg command_text
  address system command_text with output stem lines.
  if lines.0 > 0 then return strip(lines.1)
  return ""
