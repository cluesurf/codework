class Model {
    has Bool $.running is rw = False;
}

sub subscriptions(Model $model --> Supply) {
    $model.running ?? Supply.interval(1).map({ 'Tick' }) !! Supply
}

my $model = Model.new(running => True);
my $active = subscriptions($model);
say $active.defined ?? 'Every(1000ms, Tick)' !! 'none';

$model.running = False;
my $inactive = subscriptions($model);
say $inactive.defined ?? 'Every(1000ms, Tick)' !! 'none';
