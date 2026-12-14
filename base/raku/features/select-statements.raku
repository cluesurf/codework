sub selectReadyChannel(--> Str) {
    my Channel $channel-a = Channel.new;
    my Channel $channel-b = Channel.new;
    $channel-a.send('readyA');

    my Str $winner = '';
    react {
        whenever $channel-a -> $message {
            $winner = $message;
            done;
        }
        whenever $channel-b -> $message {
            $winner = $message;
            done;
        }
    }
    $winner
}

say selectReadyChannel();
