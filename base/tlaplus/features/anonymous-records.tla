---- MODULE AnonymousRecords ----
EXTENDS Sequences, TLC

FormatSummary(entry) ==
    entry.name \o ": " \o ToString(entry.score)

Result == FormatSummary([name |-> "Ada", score |-> 95])
====
