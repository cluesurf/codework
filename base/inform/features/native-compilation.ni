"Native Compilation"

[Inform 10 compiles source via ANSI C to a native executable:
 inform7 -project Hello.inform -format=C
 cc -O2 Hello.inform/Build/output.c -o hello]

The Stage is a room.

When play begins:
	say "Hello, Ada![line break]";
	end the story.
