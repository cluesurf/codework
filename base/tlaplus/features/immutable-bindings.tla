---- MODULE ImmutableBindings ----
EXTENDS Integers

Port == 8080
NextPort == Port + 1

\* Redefining Port == 9090 in this scope is rejected by SANY.
====
