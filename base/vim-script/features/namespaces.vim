vim9script

# Autoload prefixes qualify identically named functions cleanly
def g:csv#Format(items: list<string>): string
    return join(items, ',')
enddef

def g:tsv#Format(items: list<string>): string
    return join(items, "\t")
enddef

echo g:csv#Format(['ada', '42'])
echo g:tsv#Format(['ada', '42'])
