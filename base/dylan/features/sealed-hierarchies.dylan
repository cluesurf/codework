define sealed abstract class <payment> (<object>)
  constant slot amount :: <integer>, required-init-keyword: amount:;
end class;

define sealed class <cash> (<payment>) end class;
define sealed class <card> (<payment>)
  constant slot last-four :: <string>, required-init-keyword: last-four:;
end class;

define generic fee (payment :: <payment>) => (cents :: <integer>);
define sealed domain fee (<payment>);

define method fee (p :: <cash>) => (cents :: <integer>) 0 end;
define method fee (p :: <card>) => (cents :: <integer>) floor/(p.amount * 3, 100) end;

fee(make(<card>, amount: 1000, last-four: "4242")); // 30
