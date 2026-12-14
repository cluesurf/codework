vim9script

def Greet(name: string, punctuation: string = '!'): string
    return $'Hello, {name}{punctuation}'
enddef

echo Greet('Ada')
echo Greet('Ada', '?')
