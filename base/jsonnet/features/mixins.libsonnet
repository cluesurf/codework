local Timestamped = {
  tag(text):: '[2026] ' + text,
};

local Note = Timestamped + {
  kind: 'note',
};

local Alert = Timestamped + {
  kind: 'alert',
};

{
  noteTag: Note.tag('hello'),    // "[2026] hello"
  alertTag: Alert.tag('disk'),   // "[2026] disk"
}
