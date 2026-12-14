* Build the greet_cli project and executable using VFP's built-in builder
BUILD PROJECT greet_cli FROM greet_cli.prg
BUILD EXE greet_cli.exe FROM greet_cli RECOMPILE

* Entry file greet_cli.prg:
? "Hello from greet-cli!"
