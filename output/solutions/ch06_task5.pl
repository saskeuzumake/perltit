#!/usr/bin/env perl
# Глава 6. Решение задачи 6.5: инвентарь на хеше хешей
use strict;
use warnings;

my %stock = (
    fruit => { apple => 10, pear => 5 },
    veg   => { carrot => 7, onion => 3 },
);

for my $cat (sort keys %stock) {
    my $total = 0;
    $total += $_ for values %{ $stock{$cat} };
    print "$cat: $total\n";
}
