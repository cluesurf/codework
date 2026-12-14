class Animal {
    method sound(--> Str) { 'silent' }
}

class Dog is Animal {
    method sound(--> Str) { 'woof' }
}

class Cat is Animal {
    method sound(--> Str) { 'meow' }
}

my Animal @animals = Dog.new, Cat.new;
say @animals.map(*.sound).Array.raku;
