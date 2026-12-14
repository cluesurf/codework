// Late-bound `self` dispatches method overrides dynamically on the receiver.
local Animal = {
  sound():: 'silent',
  speak():: self.sound(),
};

local Dog = Animal + { sound():: 'woof' };
local Cat = Animal + { sound():: 'meow' };

{
  sounds: [animal.speak() for animal in [Dog, Cat]],   // ["woof", "meow"]
}
