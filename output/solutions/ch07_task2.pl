#!/usr/bin/env perl
# Глава 7. Решение задачи 7.2: инвентарь по категориям
use strict;
use warnings;

my @rows = (
    { category => "fruit", item => "apple",  qty => 10 },
    { category => "fruit", item => "apple",  qty => 5  },
    { category => "fruit", item => "pear",   qty => 7  },
    { category => "veg",   item => "carrot", qty => 3  },
);

my %stock;
for my $r (@rows) {
    $stock{ $r->{category} }{ $r->{item} } += $r->{qty};
}

for my $cat (sort keys %stock) {
    print "$cat:\n";
    for my $item (sort keys %{ $stock{$cat} }) {
        print "  $item = $stock{$cat}{$item}\n";
    }
}
