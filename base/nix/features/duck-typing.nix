let
  announce = speaker: speaker.speak null;
  dog = {
    species = "canine";
    speak = _: "woof";
  };
  robot = {
    model = "rx-7";
    speak = _: "beep";
  };
in
assert announce dog == "woof";
assert announce robot == "beep";
{
  inherit announce;
  dogSound = announce dog;
  robotSound = announce robot;
}
