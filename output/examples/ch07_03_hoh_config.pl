#!/usr/bin/env perl
# Глава 7. Пример 3: конфигурация на хеше хешей
use strict;
use warnings;

my %config = (
    database => { host => "localhost", port => 5432 },
    cache    => { host => "localhost", port => 6379 },
);

# значения по умолчанию + переопределения сервиса
my %defaults = (host => "127.0.0.1", port => 0, timeout => 30);

for my $service (sort keys %config) {
    my %merged = (%defaults, %{ $config{$service} });
    print "$service: $merged{host}:$merged{port}, timeout=$merged{timeout}\n";
}
