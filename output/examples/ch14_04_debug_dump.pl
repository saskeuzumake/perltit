#!/usr/bin/env perl
# Глава 14. Пример 4: отладка структуры и стека
use strict;
use warnings;
use Data::Dumper;
use Carp qw(cluck);

sub load_config {
    my (%args) = @_;
    cluck "load_config вызвана" if $ENV{DEBUG};
    return { name => $args{name} // "demo", values => [1, 2, 3] };
}

my $cfg = load_config(name => "test");
print Dumper($cfg);
