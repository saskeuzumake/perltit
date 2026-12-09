#!/usr/bin/env perl
# Глава 2. Управление потоком
use strict;
use warnings;

my @values = (3, 8, 2, 10);
for my $value (@values) {
    next if $value < 3;
    last if $value > 9;
    print "$value\n";
}
