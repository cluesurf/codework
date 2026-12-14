---- MODULE HelloDemo ----
EXTENDS Sequences, TLC

\* Configured via TLA_LIBRARY / CommunityModules package manifest for hello-demo.
PackageName == "hello-demo"
Greeting == "Hello from " \o PackageName

ASSUME PrintT(Greeting)
====
