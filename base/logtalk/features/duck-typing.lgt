:- object(dog).
    :- public(speak/1).
    speak('woof').
:- end_object.

:- object(robot).
    :- public(speak/1).
    speak('beep').
:- end_object.

:- object(announcer).
    :- public(announce/2).
    announce(Speaker, Sound) :-
        Speaker::speak(Sound).
:- end_object.
