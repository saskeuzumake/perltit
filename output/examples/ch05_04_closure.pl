#!/usr/bin/env perl
# Глава 5. Пример 4: замыкание-фабрика
use strict;
use warnings;

sub make_counter {
    my $count = 0;
    return sub { return ++$count };
}

my $c1 = make_counter();
my $c2 = make_counter();

print $c1->(), " ", $c1->(), " ", $c2->(), "\n";   # 1 2 1
