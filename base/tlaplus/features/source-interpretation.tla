---- MODULE Hello ----
EXTENDS TLC

\* Run directly without compilation: java -cp tla2tools.jar tlc2.TLC Hello.tla
ASSUME PrintT("Hello, Ada!")
====
