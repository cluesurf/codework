my Channel $channel = Channel.new;

my $producer = start {
    $channel.send(21);
    $channel.close;
};

my Int $received = $channel.receive;
await $producer;
say $received * 2;
