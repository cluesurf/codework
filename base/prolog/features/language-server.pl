% Install the official SWI-Prolog LSP server pack:
%   swipl -g "pack_install(lsp_server), halt"
% Start over stdio:
%   swipl -g "use_module(library(lsp_server)), lsp_server:main" -t halt -- stdio
:- module(language_server_demo, [greet/2, main/0]).

%%! greet(+Name:string, -Message:string) is det.
%  Builds a greeting; LSP hover displays this mode signature and source span.
greet(Name, Message) :-
    format(string(Message), 'Hello, ~s!', [Name]).

main :-
    greet("Ada", Message),
    Message == "Hello, Ada!",
    writeln(Message).
