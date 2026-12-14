-- Inline map literal with '#' key-value bindings and '#' key lookup
seed = LOAD 'seed.csv' USING PigStorage(',') AS (id:int);

configs = FOREACH seed GENERATE
    ['http'#80, 'https'#443, 'ssh'#22] AS ports;

https_port = FOREACH configs GENERATE ports#'https' AS port;
DUMP https_port;
