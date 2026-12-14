animal := class:
    Sound() : string =
        "generic"

dog := class(animal):
    Sound<override>() : string =
        "woof"

cat := class(animal):
    Sound<override>() : string =
        "meow"

CollectSounds() : []string =
    Animals : []animal = array{dog{}, cat{}}
    for (Entry : Animals):
        Entry.Sound()
