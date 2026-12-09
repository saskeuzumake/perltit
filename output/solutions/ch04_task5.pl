#!/usr/bin/env perl
# Глава 4. Решение задачи 4.5: таблица умножения
use strict;
use warnings;

for my $i (1 .. 9) {
    for my $j (1 .. 9) {
        printf "%4d", $i * $j;
    }
    print "\n";
}
