#!/usr/bin/env perl
# Глава 4. Пример 1: числовое и строковое сравнение
use strict;
use warnings;

my @values = ("10", "9", "abc");

for my $v (@values) {
    if ($v == 10) {
        print "$v == 10 (числовое сравнение)\n";
    }
    if ($v eq "10") {
        print "$v eq '10' (строковое сравнение)\n";
    }
}
