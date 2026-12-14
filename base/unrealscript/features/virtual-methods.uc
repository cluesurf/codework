class Animal extends Object;
function string Sound() { return "..."; }

class Dog extends Animal;
function string Sound() { return "woof"; }

class Cat extends Animal;
function string Sound() { return "meow"; }

function array<string> CollectSounds(array<Animal> Animals) {
    local array<string> Results;
    local Animal Current;
    foreach Animals(Current) {
        Results.AddItem(Current.Sound());
    }
    return Results;
}
