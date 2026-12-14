local announce(speaker) = speaker.speak();

local dog = {
  breed: 'collie',
  speak():: 'woof',
};

local robot = {
  serial: 'RX-7',
  speak():: 'beep',
};

{
  dogSays: announce(dog),       // "woof"
  robotSays: announce(robot),   // "beep"
}
