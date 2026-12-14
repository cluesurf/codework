type CounterMessage =
  { increment }
  or { (int -> void) get_count }

function counterHandler(int state, CounterMessage message) {
  match (message) {
    case { increment }: { set: state + 1 }
    case { get_count: reply }:
      reply(state);
      { unchanged }
  }
}

counter = Session.make(0, counterHandler);
Session.send(counter, { increment });
Session.send(counter, { increment });
Session.send(counter, { get_count: function(count) { println("{count}") } });
