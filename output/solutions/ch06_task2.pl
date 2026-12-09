#!/usr/bin/env perl
# Глава 6. Решение задачи 6.2: группировка по ключу
use strict;
use warnings;

my @words = qw(apple apricot banana blueberry cherry);
my %groups;
for my $w (@words) {
    my $key = substr($w, 0, 1);
    push @{ $groups{$key} }, $w;
}
for my $k (sort keys %groups) {
    print "$k: ", join(", ", @{ $groups{$k} }), "\n";
}
